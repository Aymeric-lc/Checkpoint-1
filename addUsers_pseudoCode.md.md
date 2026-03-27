# Script de création d'utilisateurs
Début
_Si_ le **nombre d'arguments** = **0**
	_Alors_ le **dire** à l'utilisateur du script
	Et **quitter** le script
_Boucle_ pour _récupérer_ les **arguments** et les _mettre dans_ une **variable**
_Faire_
	_Si_ le **user_name** que l'on souhaite créer **existe** 
	 _Alors_
		 Le **Dire** à l'utilisateur du script
	 _Sinon_
		 **Créer** le nouvel utilisateur
			_Si_ la commande précédente est un **succès**
		    _Alors_ 
			    le **dire** à l'utilisateur du script
			_Sinon_ 
				 **Dire**  à l'utilisateur du script qu'une **erreur** est survenue
Fin