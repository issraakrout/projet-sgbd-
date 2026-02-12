import React, { useState } from 'react';
import { Package, Truck, ClipboardList, Plus, Search, Edit2, Trash2, X, Check, AlertCircle } from 'lucide-react';

const GestionSystem = () => {
  const [currentView, setCurrentView] = useState('main');
  const [showDialog, setShowDialog] = useState(false);
  const [dialogType, setDialogType] = useState('');
  const [selectedItem, setSelectedItem] = useState(null);

  // Sample data
  const [articles, setArticles] = useState([
    { ref: 'A005', designation: 'Souris Optique', prix: 25.00, stock: 25 },
    { ref: 'A007', designation: 'Ordinateur portable', prix: 1200.00, stock: 10 },
    { ref: 'A009', designation: 'GoPro Iféto 18', prix: 150.00, stock: 13 },
    { ref: 'A011', designation: 'Esoureurs sans fil', prix: 85.00, stock: 50 },
  ]);

  const [commandes, setCommandes] = useState([
    { num: '0001', client: '4001', date: '04/04/2024', etat: 'EC' },
    { num: '0002', client: '4002', date: '03/04/2024', etat: 'PR' },
    { num: '0003', client: '4003', date: '02/04/2024', etat: 'IC' },
    { num: '0004', client: '4004', date: '01/04/2024', etat: 'LI' },
  ]);

  const [livraisons, setLivraisons] = useState([
    { num: '1001', date: '07/04/2024', livreur: 'Alice Dupon', mode: 'Carte', etat: 'Livrée', ville: 'Paris' },
    { num: '1002', date: '03/04/2024', livreur: 'Bek Martin', mode: 'Chèque', etat: 'En attente', ville: 'Lyon' },
    { num: '1003', date: '05/04/2024', livreur: 'Claire Bernard', mode: 'Expèces', etat: 'Livree', ville: 'Marseille' },
  ]);

  const MainMenu = () => (
    <div className="min-h-screen bg-gradient-to-br from-slate-50 to-slate-100 p-8">
      <div className="max-w-6xl mx-auto">
        <h1 className="text-4xl font-bold text-slate-800 mb-12 text-center">
          Système de Gestion Principal
        </h1>
        
        <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
          <button
            onClick={() => setCurrentView('commandes')}
            className="bg-white rounded-2xl p-8 shadow-lg hover:shadow-xl transition-all duration-300 hover:-translate-y-1 group"
          >
            <div className="flex flex-col items-center gap-4">
              <div className="w-20 h-20 bg-blue-500 rounded-2xl flex items-center justify-center group-hover:bg-blue-600 transition-colors">
                <ClipboardList className="w-10 h-10 text-white" />
              </div>
              <h2 className="text-xl font-semibold text-slate-700">Gestion des Commandes</h2>
            </div>
          </button>

          <button
            onClick={() => setCurrentView('livraisons')}
            className="bg-white rounded-2xl p-8 shadow-lg hover:shadow-xl transition-all duration-300 hover:-translate-y-1 group"
          >
            <div className="flex flex-col items-center gap-4">
              <div className="w-20 h-20 bg-emerald-500 rounded-2xl flex items-center justify-center group-hover:bg-emerald-600 transition-colors">
                <Truck className="w-10 h-10 text-white" />
              </div>
              <h2 className="text-xl font-semibold text-slate-700">Gestion des Livraisons</h2>
            </div>
          </button>

          <button
            onClick={() => setCurrentView('articles')}
            className="bg-white rounded-2xl p-8 shadow-lg hover:shadow-xl transition-all duration-300 hover:-translate-y-1 group"
          >
            <div className="flex flex-col items-center gap-4">
              <div className="w-20 h-20 bg-purple-500 rounded-2xl flex items-center justify-center group-hover:bg-purple-600 transition-colors">
                <Package className="w-10 h-10 text-white" />
              </div>
              <h2 className="text-xl font-semibold text-slate-700">Gestion des Articles</h2>
            </div>
          </button>
        </div>
      </div>
    </div>
  );

  const ArticlesView = () => (
    <div className="min-h-screen bg-slate-50 p-6">
      <div className="max-w-7xl mx-auto">
        <div className="bg-white rounded-xl shadow-md p-6 mb-6">
          <div className="flex items-center justify-between mb-6">
            <h2 className="text-2xl font-bold text-slate-800">Gestion des Articles</h2>
            <button
              onClick={() => setCurrentView('main')}
              className="px-4 py-2 bg-slate-200 hover:bg-slate-300 rounded-lg transition-colors"
            >
              Retour
            </button>
          </div>

          <div className="flex gap-3 mb-6">
            <input
              type="text"
              placeholder="Rechercher par référence..."
              className="flex-1 px-4 py-2 border border-slate-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500"
            />
            <button className="px-6 py-2 bg-purple-500 hover:bg-purple-600 text-white rounded-lg flex items-center gap-2 transition-colors">
              <Search className="w-4 h-4" />
              Rechercher
            </button>
            <button
              onClick={() => {
                setDialogType('addArticle');
                setShowDialog(true);
              }}
              className="px-6 py-2 bg-emerald-500 hover:bg-emerald-600 text-white rounded-lg flex items-center gap-2 transition-colors"
            >
              <Plus className="w-4 h-4" />
              Nouveau
            </button>
          </div>

          <div className="overflow-hidden rounded-lg border border-slate-200">
            <table className="w-full">
              <thead className="bg-slate-100">
                <tr>
                  <th className="px-6 py-3 text-left text-sm font-semibold text-slate-700">Référence</th>
                  <th className="px-6 py-3 text-left text-sm font-semibold text-slate-700">Désignation</th>
                  <th className="px-6 py-3 text-left text-sm font-semibold text-slate-700">Prix</th>
                  <th className="px-6 py-3 text-left text-sm font-semibold text-slate-700">Stock</th>
                  <th className="px-6 py-3 text-left text-sm font-semibold text-slate-700">Actions</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-slate-200">
                {articles.map((article, idx) => (
                  <tr key={idx} className="hover:bg-slate-50 transition-colors">
                    <td className="px-6 py-4 text-sm text-slate-800">{article.ref}</td>
                    <td className="px-6 py-4 text-sm text-slate-800">{article.designation}</td>
                    <td className="px-6 py-4 text-sm text-slate-800">{article.prix.toFixed(2)} €</td>
                    <td className="px-6 py-4 text-sm text-slate-800">{article.stock}</td>
                    <td className="px-6 py-4">
                      <div className="flex gap-2">
                        <button className="p-2 text-blue-600 hover:bg-blue-50 rounded-lg transition-colors">
                          <Edit2 className="w-4 h-4" />
                        </button>
                        <button className="p-2 text-red-600 hover:bg-red-50 rounded-lg transition-colors">
                          <Trash2 className="w-4 h-4" />
                        </button>
                      </div>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </div>
      </div>
    </div>
  );

  const CommandesView = () => (
    <div className="min-h-screen bg-slate-50 p-6">
      <div className="max-w-7xl mx-auto">
        <div className="bg-white rounded-xl shadow-md p-6 mb-6">
          <div className="flex items-center justify-between mb-6">
            <h2 className="text-2xl font-bold text-slate-800">Gestion des Commandes</h2>
            <button
              onClick={() => setCurrentView('main')}
              className="px-4 py-2 bg-slate-200 hover:bg-slate-300 rounded-lg transition-colors"
            >
              Retour
            </button>
          </div>

          <div className="flex gap-3 mb-6">
            <button
              onClick={() => {
                setDialogType('addCommande');
                setShowDialog(true);
              }}
              className="px-6 py-2 bg-blue-500 hover:bg-blue-600 text-white rounded-lg flex items-center gap-2 transition-colors"
            >
              <Plus className="w-4 h-4" />
              Ajouter Commande
            </button>
            <button className="px-6 py-2 bg-emerald-500 hover:bg-emerald-600 text-white rounded-lg transition-colors">
              Modifier État
            </button>
            <button className="px-6 py-2 bg-slate-500 hover:bg-slate-600 text-white rounded-lg transition-colors">
              Rechercher
            </button>
          </div>

          <div className="overflow-hidden rounded-lg border border-slate-200">
            <table className="w-full">
              <thead className="bg-slate-100">
                <tr>
                  <th className="px-6 py-3 text-left text-sm font-semibold text-slate-700">N° Commande</th>
                  <th className="px-6 py-3 text-left text-sm font-semibold text-slate-700">N° Client</th>
                  <th className="px-6 py-3 text-left text-sm font-semibold text-slate-700">Date</th>
                  <th className="px-6 py-3 text-left text-sm font-semibold text-slate-700">État</th>
                  <th className="px-6 py-3 text-left text-sm font-semibold text-slate-700">Actions</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-slate-200">
                {commandes.map((cmd, idx) => (
                  <tr key={idx} className="hover:bg-slate-50 transition-colors">
                    <td className="px-6 py-4 text-sm text-slate-800">{cmd.num}</td>
                    <td className="px-6 py-4 text-sm text-slate-800">{cmd.client}</td>
                    <td className="px-6 py-4 text-sm text-slate-800">{cmd.date}</td>
                    <td className="px-6 py-4">
                      <span className={`px-3 py-1 rounded-full text-xs font-medium ${
                        cmd.etat === 'EC' ? 'bg-blue-100 text-blue-800' :
                        cmd.etat === 'PR' ? 'bg-yellow-100 text-yellow-800' :
                        cmd.etat === 'IC' ? 'bg-purple-100 text-purple-800' :
                        'bg-green-100 text-green-800'
                      }`}>
                        {cmd.etat}
                      </span>
                    </td>
                    <td className="px-6 py-4">
                      <button
                        onClick={() => {
                          setSelectedItem(cmd);
                          setDialogType('modifyState');
                          setShowDialog(true);
                        }}
                        className="p-2 text-blue-600 hover:bg-blue-50 rounded-lg transition-colors"
                      >
                        <Edit2 className="w-4 h-4" />
                      </button>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </div>
      </div>
    </div>
  );

  const LivraisonsView = () => (
    <div className="min-h-screen bg-slate-50 p-6">
      <div className="max-w-7xl mx-auto">
        <div className="bg-white rounded-xl shadow-md p-6 mb-6">
          <div className="flex items-center justify-between mb-6">
            <h2 className="text-2xl font-bold text-slate-800">Gestion des Livraisons</h2>
            <button
              onClick={() => setCurrentView('main')}
              className="px-4 py-2 bg-slate-200 hover:bg-slate-300 rounded-lg transition-colors"
            >
              Retour
            </button>
          </div>

          <div className="flex gap-3 mb-6">
            <input
              type="text"
              placeholder="N° Commande"
              className="px-4 py-2 border border-slate-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-emerald-500"
            />
            <input
              type="text"
              placeholder="Livreur"
              className="px-4 py-2 border border-slate-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-emerald-500"
            />
            <input
              type="text"
              placeholder="Ville"
              className="px-4 py-2 border border-slate-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-emerald-500"
            />
            <button className="px-6 py-2 bg-emerald-500 hover:bg-emerald-600 text-white rounded-lg flex items-center gap-2 transition-colors">
              <Search className="w-4 h-4" />
              Rechercher
            </button>
          </div>

          <div className="overflow-hidden rounded-lg border border-slate-200">
            <table className="w-full">
              <thead className="bg-slate-100">
                <tr>
                  <th className="px-6 py-3 text-left text-sm font-semibold text-slate-700">N° Commande</th>
                  <th className="px-6 py-3 text-left text-sm font-semibold text-slate-700">Date</th>
                  <th className="px-6 py-3 text-left text-sm font-semibold text-slate-700">Livreur</th>
                  <th className="px-6 py-3 text-left text-sm font-semibold text-slate-700">Mode Paiement</th>
                  <th className="px-6 py-3 text-left text-sm font-semibold text-slate-700">État</th>
                  <th className="px-6 py-3 text-left text-sm font-semibold text-slate-700">Ville</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-slate-200">
                {livraisons.map((liv, idx) => (
                  <tr key={idx} className="hover:bg-slate-50 transition-colors">
                    <td className="px-6 py-4 text-sm text-slate-800">{liv.num}</td>
                    <td className="px-6 py-4 text-sm text-slate-800">{liv.date}</td>
                    <td className="px-6 py-4 text-sm text-slate-800">{liv.livreur}</td>
                    <td className="px-6 py-4 text-sm text-slate-800">{liv.mode}</td>
                    <td className="px-6 py-4">
                      <span className={`px-3 py-1 rounded-full text-xs font-medium ${
                        liv.etat === 'Livrée' || liv.etat === 'Livree' 
                          ? 'bg-green-100 text-green-800' 
                          : 'bg-yellow-100 text-yellow-800'
                      }`}>
                        {liv.etat}
                      </span>
                    </td>
                    <td className="px-6 py-4 text-sm text-slate-800">{liv.ville}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>

          <div className="flex gap-3 mt-6">
            <button className="px-6 py-2 bg-emerald-500 hover:bg-emerald-600 text-white rounded-lg transition-colors">
              Ajouter Livraison
            </button>
            <button className="px-6 py-2 bg-blue-500 hover:bg-blue-600 text-white rounded-lg transition-colors">
              Modifier Livraison
            </button>
            <button className="px-6 py-2 bg-red-500 hover:bg-red-600 text-white rounded-lg transition-colors">
              Supprimer Livraison
            </button>
          </div>
        </div>
      </div>
    </div>
  );

  const Dialog = () => {
    if (!showDialog) return null;

    return (
      <div className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
        <div className="bg-white rounded-2xl shadow-2xl max-w-md w-full p-6 transform transition-all">
          <div className="flex items-center justify-between mb-6">
            <h3 className="text-xl font-bold text-slate-800">
              {dialogType === 'addArticle' && 'Ajouter un Article'}
              {dialogType === 'addCommande' && 'Ajouter une Commande'}
              {dialogType === 'modifyState' && 'Modifier État Commande'}
              {dialogType === 'success' && 'Succès'}
              {dialogType === 'error' && 'Erreur'}
            </h3>
            <button
              onClick={() => setShowDialog(false)}
              className="text-slate-400 hover:text-slate-600 transition-colors"
            >
              <X className="w-6 h-6" />
            </button>
          </div>

          {dialogType === 'success' && (
            <div className="text-center py-6">
              <div className="w-16 h-16 bg-green-100 rounded-full flex items-center justify-center mx-auto mb-4">
                <Check className="w-8 h-8 text-green-600" />
              </div>
              <p className="text-slate-700 mb-6">Article ajouté avec succès.</p>
              <button
                onClick={() => setShowDialog(false)}
                className="px-6 py-2 bg-green-500 hover:bg-green-600 text-white rounded-lg transition-colors"
              >
                OK
              </button>
            </div>
          )}

          {dialogType === 'error' && (
            <div className="text-center py-6">
              <div className="w-16 h-16 bg-red-100 rounded-full flex items-center justify-center mx-auto mb-4">
                <AlertCircle className="w-8 h-8 text-red-600" />
              </div>
              <p className="text-slate-700 mb-6">Article introuvable ou déjà supprimé logiquement.</p>
              <button
                onClick={() => setShowDialog(false)}
                className="px-6 py-2 bg-slate-500 hover:bg-slate-600 text-white rounded-lg transition-colors"
              >
                OK
              </button>
            </div>
          )}

          {(dialogType === 'addArticle' || dialogType === 'addCommande') && (
            <div className="space-y-4">
              <input
                type="text"
                placeholder="Référence"
                className="w-full px-4 py-3 border border-slate-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500"
              />
              <input
                type="text"
                placeholder="Désignation"
                className="w-full px-4 py-3 border border-slate-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500"
              />
              <div className="flex gap-3 mt-6">
                <button
                  onClick={() => {
                    setDialogType('success');
                  }}
                  className="flex-1 px-6 py-3 bg-blue-500 hover:bg-blue-600 text-white rounded-lg transition-colors font-medium"
                >
                  Enregistrer
                </button>
                <button
                  onClick={() => setShowDialog(false)}
                  className="flex-1 px-6 py-3 bg-slate-200 hover:bg-slate-300 text-slate-700 rounded-lg transition-colors font-medium"
                >
                  Annuler
                </button>
              </div>
            </div>
          )}

          {dialogType === 'modifyState' && (
            <div className="space-y-4">
              <div>
                <label className="block text-sm font-medium text-slate-700 mb-2">
                  Nouvel État
                </label>
                <select className="w-full px-4 py-3 border border-slate-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
                  <option>EC - En cours</option>
                  <option>PR - Préparation</option>
                  <option>LI - Livrée</option>
                  <option>AN - Annulée</option>
                </select>
              </div>
              <div className="bg-green-50 border border-green-200 rounded-lg p-4 flex items-start gap-3">
                <Check className="w-5 h-5 text-green-600 mt-0.5 flex-shrink-0" />
                <p className="text-sm text-green-800">
                  L'état de la commande {selectedItem?.num} a été mis à jour avec succès.
                </p>
              </div>
              <button
                onClick={() => setShowDialog(false)}
                className="w-full px-6 py-3 bg-blue-500 hover:bg-blue-600 text-white rounded-lg transition-colors font-medium"
              >
                OK
              </button>
            </div>
          )}
        </div>
      </div>
    );
  };

  return (
    <>
      {currentView === 'main' && <MainMenu />}
      {currentView === 'articles' && <ArticlesView />}
      {currentView === 'commandes' && <CommandesView />}
      {currentView === 'livraisons' && <LivraisonsView />}
      <Dialog />
    </>
  );
};

export default GestionSystem;