import React, { useState } from 'react';
import { useTranslation } from 'react-i18next';
import './DataTable.css';
import { Trash2, Lock, Unlock, ChevronLeft, ChevronRight, UserPlus, UserMinus, Edit} from 'lucide-react';

export default function DataTable({
  columns,
  data,
  onBlock,
  onDelete,
  onRoleChange,
  itemsPerPage = 10,
  idKey = "id",
  onEdit,
  onRowClick,
}) {
  const [currentPage, setCurrentPage] = useState(1);
  const { t } = useTranslation();

  const indexOfLastItem = currentPage * itemsPerPage;
  const indexOfFirstItem = indexOfLastItem - itemsPerPage;
  const currentItems = data.slice(indexOfFirstItem, indexOfLastItem);
  const totalPages = Math.ceil(data.length / itemsPerPage);

  const nextPage = () => setCurrentPage((prev) => Math.min(prev + 1, totalPages));
  const prevPage = () => setCurrentPage((prev) => Math.max(prev - 1, 1));

  return (
    <div className="table-container">
      <table className="custom-table">
        <thead>
          <tr>
            {columns.map((col) => (
              <th key={col.key}>{col.label}</th>
            ))}
            <th className="actions-header">{t('table.actions')}</th>
          </tr>
        </thead>
        <tbody>
          {currentItems.length > 0 ? (
            currentItems.map((item, index) => {
              const itemId = item[idKey];
              const isBlocked = item.isBlocked || item.blocked || item.active === false;

              return (
                <tr
                  key={itemId || index}
                  className={`${isBlocked ? 'row-blocked' : ''} ${onRowClick ? 'row-clickable' : ''}`}
                  onClick={onRowClick ? () => onRowClick(item) : undefined}
                >
                  {columns.map((col) => (
                    <td key={col.key}>
                      {col.render
                        ? col.render(item[col.key], item)
                        : col.key === 'role'
                          ? <span className={`badge ${item[col.key]}`}>{item[col.key]}</span>
                          : item[col.key]
                      }
                    </td>
                  ))}

                  <td className="actions-cell" onClick={onRowClick ? (e) => e.stopPropagation() : undefined}>
                    {onEdit && (
                      <button className="action-btn edit-btn" onClick={() => onEdit(item)} title={t('table.btn.edit')}>
                        <Edit size={18} />
                      </button>
                    )}
                    {onRoleChange && (
                      <button
                        className="action-btn role-btn"
                        onClick={() => onRoleChange(item)}
                        title={item.role === 'USER' ? t('table.btn.makeOrganizer') : t('table.btn.demote')}
                      >
                        {item.role === 'USER' ? <UserPlus size={18} /> : <UserMinus size={18} />}
                      </button>
                    )}

                    {onBlock && (
                      <button
                        className={`action-btn block-btn ${isBlocked ? 'unblock' : ''}`}
                        onClick={() => onBlock(item)}
                        title={isBlocked ? t('table.btn.unblock') : t('table.btn.block')}
                      >
                        {isBlocked ? <Unlock size={18} /> : <Lock size={18} />}
                      </button>
                    )}

                    {onDelete && (
                      <button
                        className="action-btn delete-btn"
                        onClick={() => onDelete(itemId)}
                        title={t('table.btn.delete')}
                      >
                        <Trash2 size={18} />
                      </button>
                    )}
                  </td>
                </tr>
              );
            })
          ) : (
            <tr>
              <td colSpan={columns.length + 1} className="no-data">{t('table.noData')}</td>
            </tr>
          )}
        </tbody>
      </table>

      {totalPages > 1 && (
        <div className="pagination">
          <button onClick={prevPage} disabled={currentPage === 1} className="page-btn">
            <ChevronLeft size={20} />
          </button>
          <span className="page-numbers">{currentPage} / {totalPages}</span>
          <button onClick={nextPage} disabled={currentPage === totalPages} className="page-btn">
            <ChevronRight size={20} />
          </button>
        </div>
      )}
    </div>
  );
}
