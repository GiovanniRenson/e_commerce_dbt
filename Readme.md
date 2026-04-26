pour la mise sur pieds de notre mimi projet d'etude de la mise sur pieds d'un data_warehouse avec dbt
voici ce qui en ressort donc les grandes lignes sont celle-si

on a besoin de usge du docker-compose ainsi que celui du docker-file 
apres generation du dataset on doit passer a usage du dbt donc le moyer pour ouvrir avec docker est ceci 
docker compose run --rm dbt init
lorsque cette commamnde a ete excuter le project_dbt a ete initailise avec succes. Mais maintenant on a deplacer notre fichier data_source dans le dossier seed se trouvant dans le le projet initialiser pui on saisir cette nouvelle commande
docker compose run --rm dbt seed --project-dir dbt_project

la commande precedente a permis d'insere toute nos donnes dans une base de donnes donc maintenant nous sommes dans une autres phases qui consiste a excuter cela donc la commande a proprie est celle-ci
docker exec -it dbt_postgres psql -U dbt_user -d dbt_warehouse
cette phase etait une partie du projet ou l'on verifier si nos donnes sont bien entre dans notre base de donnes

la suite du project consiste a mettre sur pieds la couche de bronze donc le principe consite a mettre sur pieds le scripts sql et de lancer la commande docker suivantes 
docker compose run --rm dbt run --project-dir dbt_project

maitenant on passe a la couche d'argent (sliver)
dans cette couche on mais sur pieds le script nous permettant de nettoyer nos donnes donc nous avons sur les mains et apres cela nous executons la commande docker pour run dbt afin que les modifications apporter soit inserer a interieur proprement
docker compose run --rm dbt run --project-dir dbt_project

