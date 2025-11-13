'use client';

import { useState, useEffect } from 'react';
import { Database, Table, Eye, RefreshCw } from 'lucide-react';

interface TableInfo {
  name: string;
  rows: number;
  type: string;
}

interface ColumnInfo {
  Field: string;
  Type: string;
  Null: string;
  Key: string;
  Default: string | null;
  Extra: string;
}

export default function AdminDatabasePage() {
  const [tables, setTables] = useState<TableInfo[]>([]);
  const [selectedTable, setSelectedTable] = useState<string>('');
  const [columns, setColumns] = useState<ColumnInfo[]>([]);
  const [tableData, setTableData] = useState<any[]>([]);
  const [loading, setLoading] = useState(false);
  const [structureLoading, setStructureLoading] = useState(false);

  useEffect(() => {
    fetchTables();
  }, []);

  const fetchTables = async () => {
    setLoading(true);
    try {
      const response = await fetch('/api/admin/database/tables');
      console.log('Response status:', response.status);
      const data = await response.json();
      console.log('Response data:', data);
      console.log('Tables:', data.tables);
      setTables(data.tables || []);
    } catch (error) {
      console.error('Failed to fetch tables:', error);
    } finally {
      setLoading(false);
    }
  };

  const handleTableSelect = async (tableName: string) => {
    setSelectedTable(tableName);
    setStructureLoading(true);
    
    try {
      // Fetch table structure
      const structureRes = await fetch(`/api/admin/database/structure?table=${tableName}`);
      const structureData = await structureRes.json();
      setColumns(structureData.columns || []);

      // Fetch table data (limited to 100 rows)
      const dataRes = await fetch(`/api/admin/database/data?table=${tableName}`);
      const tableDataRes = await dataRes.json();
      setTableData(tableDataRes.data || []);
    } catch (error) {
      console.error('Failed to fetch table details:', error);
    } finally {
      setStructureLoading(false);
    }
  };

  const getKeyBadge = (key: string) => {
    if (key === 'PRI') return <span className="px-2 py-1 bg-blue-100 text-blue-800 text-xs font-bold rounded">PRIMARY</span>;
    if (key === 'MUL') return <span className="px-2 py-1 bg-purple-100 text-purple-800 text-xs font-bold rounded">INDEX</span>;
    if (key === 'UNI') return <span className="px-2 py-1 bg-green-100 text-green-800 text-xs font-bold rounded">UNIQUE</span>;
    return null;
  };

  return (
    <div>
      {/* Header */}
      <div className="mb-6">
        <h1 className="text-3xl font-bold text-white mb-2 flex items-center gap-3">
          <Database className="w-8 h-8" />
          Database Explorer
        </h1>
        <p className="text-gray-300">View table structures and data</p>
      </div>

      {/* Stats Bar */}
      <div className="grid grid-cols-1 md:grid-cols-3 gap-4 mb-6">
        <div className="bg-gradient-to-br from-blue-500 to-blue-600 rounded-lg p-6 text-white shadow-lg">
          <div className="flex items-center justify-between">
            <div>
              <p className="text-blue-100 text-sm font-semibold mb-1">Total Tables</p>
              <p className="text-4xl font-bold">{tables.length}</p>
            </div>
            <Table className="w-12 h-12 opacity-30" />
          </div>
        </div>

        <div className="bg-gradient-to-br from-purple-500 to-purple-600 rounded-lg p-6 text-white shadow-lg">
          <div className="flex items-center justify-between">
            <div>
              <p className="text-purple-100 text-sm font-semibold mb-1">Selected Table</p>
              <p className="text-xl font-bold truncate">{selectedTable || 'None'}</p>
            </div>
            <Eye className="w-12 h-12 opacity-30" />
          </div>
        </div>

        <div className="bg-gradient-to-br from-green-500 to-green-600 rounded-lg p-6 text-white shadow-lg">
          <div className="flex items-center justify-between">
            <div>
              <p className="text-green-100 text-sm font-semibold mb-1">Total Rows</p>
              <p className="text-4xl font-bold">
                {selectedTable ? tableData.length : '—'}
              </p>
            </div>
            <Database className="w-12 h-12 opacity-30" />
          </div>
        </div>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-4 gap-6">
        {/* Left Sidebar - Tables List */}
        <div className="lg:col-span-1">
          <div className="bg-gray-800 rounded-lg shadow-lg border border-gray-700">
            <div className="p-4 border-b border-gray-700 flex items-center justify-between">
              <h2 className="text-lg font-bold text-white flex items-center gap-2">
                <Table className="w-5 h-5" />
                Tables ({tables.length})
              </h2>
              <button
                onClick={fetchTables}
                className="p-2 hover:bg-gray-700 rounded transition"
                title="Refresh tables"
              >
                <RefreshCw className="w-4 h-4 text-gray-400" />
              </button>
            </div>
            <div className="p-2 max-h-[calc(100vh-300px)] overflow-y-auto">
              {loading ? (
                <div className="text-center py-8 text-gray-400">Loading...</div>
              ) : (
                <div className="space-y-1">
                  {tables.map((table) => (
                    <button
                      key={table.name}
                      onClick={() => handleTableSelect(table.name)}
                      className={`w-full text-left px-3 py-2 rounded transition ${
                        selectedTable === table.name
                          ? 'bg-blue-600 text-white font-semibold'
                          : 'text-gray-300 hover:bg-gray-700'
                      }`}
                    >
                      <div className="flex items-center justify-between">
                        <div className="flex-1">
                          <span className="text-sm block">{table.name}</span>
                          <span className={`text-xs ${
                            selectedTable === table.name ? 'text-blue-200' : 'text-gray-500'
                          }`}>
                            {table.type === 'VIEW' ? '👁️ View' : '📋 Table'}
                          </span>
                        </div>
                        <span className="text-xs opacity-70">
                          {table.rows !== null ? table.rows : '—'}
                        </span>
                      </div>
                    </button>
                  ))}
                </div>
              )}
            </div>
          </div>
        </div>

        {/* Main Content - Table Details */}
        <div className="lg:col-span-3">
          {!selectedTable ? (
            <div className="bg-gray-800 rounded-lg shadow-lg border border-gray-700 p-12 text-center">
              <Database className="w-20 h-20 text-gray-600 mx-auto mb-4" />
              <p className="text-gray-400 text-lg font-medium">Select a table to view its structure and data</p>
            </div>
          ) : structureLoading ? (
            <div className="bg-gray-800 rounded-lg shadow-lg border border-gray-700 p-12 text-center">
              <div className="inline-block animate-spin rounded-full h-12 w-12 border-b-2 border-blue-500 mb-4"></div>
              <p className="text-gray-400">Loading table details...</p>
            </div>
          ) : (
            <div className="space-y-6">
              {/* Table Structure */}
              <div className="bg-gray-800 rounded-lg shadow-lg border border-gray-700">
                <div className="p-4 border-b border-gray-700">
                  <h2 className="text-xl font-bold text-white flex items-center gap-2">
                    <Table className="w-6 h-6 text-blue-500" />
                    Structure: {selectedTable}
                  </h2>
                </div>
                <div className="overflow-x-auto">
                  <table className="w-full">
                    <thead className="bg-gray-900">
                      <tr>
                        <th className="px-4 py-3 text-left text-xs font-bold text-gray-300 uppercase">Field</th>
                        <th className="px-4 py-3 text-left text-xs font-bold text-gray-300 uppercase">Type</th>
                        <th className="px-4 py-3 text-left text-xs font-bold text-gray-300 uppercase">Null</th>
                        <th className="px-4 py-3 text-left text-xs font-bold text-gray-300 uppercase">Key</th>
                        <th className="px-4 py-3 text-left text-xs font-bold text-gray-300 uppercase">Default</th>
                        <th className="px-4 py-3 text-left text-xs font-bold text-gray-300 uppercase">Extra</th>
                      </tr>
                    </thead>
                    <tbody className="divide-y divide-gray-700">
                      {columns.map((col, index) => (
                        <tr key={index} className="hover:bg-gray-750 transition">
                          <td className="px-4 py-3 text-sm font-mono text-blue-400">{col.Field}</td>
                          <td className="px-4 py-3 text-sm font-mono text-gray-300">{col.Type}</td>
                          <td className="px-4 py-3 text-sm text-gray-300">{col.Null}</td>
                          <td className="px-4 py-3 text-sm">{getKeyBadge(col.Key)}</td>
                          <td className="px-4 py-3 text-sm text-gray-400 font-mono">
                            {col.Default === null ? <span className="italic">NULL</span> : col.Default}
                          </td>
                          <td className="px-4 py-3 text-sm text-gray-400">{col.Extra}</td>
                        </tr>
                      ))}
                    </tbody>
                  </table>
                </div>
              </div>

              {/* Table Data */}
              <div className="bg-gray-800 rounded-lg shadow-lg border border-gray-700">
                <div className="p-4 border-b border-gray-700">
                  <h2 className="text-xl font-bold text-white flex items-center gap-2">
                    <Eye className="w-6 h-6 text-green-500" />
                    Data: {selectedTable} ({tableData.length} rows)
                  </h2>
                </div>
                <div className="overflow-x-auto max-h-[500px] overflow-y-auto">
                  {tableData.length === 0 ? (
                    <div className="p-8 text-center text-gray-400">
                      No data in this table
                    </div>
                  ) : (
                    <table className="w-full">
                      <thead className="bg-gray-900 sticky top-0">
                        <tr>
                          {Object.keys(tableData[0] || {}).map((key) => (
                            <th key={key} className="px-4 py-3 text-left text-xs font-bold text-gray-300 uppercase whitespace-nowrap">
                              {key}
                            </th>
                          ))}
                        </tr>
                      </thead>
                      <tbody className="divide-y divide-gray-700">
                        {tableData.map((row, rowIndex) => (
                          <tr key={rowIndex} className="hover:bg-gray-750 transition">
                            {Object.values(row).map((value: any, colIndex) => (
                              <td key={colIndex} className="px-4 py-2 text-sm text-gray-300 font-mono whitespace-nowrap">
                                {value === null ? (
                                  <span className="italic text-gray-500">NULL</span>
                                ) : typeof value === 'boolean' ? (
                                  <span className={value ? 'text-green-400' : 'text-red-400'}>
                                    {value.toString()}
                                  </span>
                                ) : (
                                  String(value)
                                )}
                              </td>
                            ))}
                          </tr>
                        ))}
                      </tbody>
                    </table>
                  )}
                </div>
              </div>
            </div>
          )}
        </div>
      </div>
    </div>
  );
}
