# powerbi

structure

📁 .azuredevops/
 ├─ 📄 pr-pipeline.yml         <-- Appelle ce qu'il y a dans "build"
 ├─ 📄 cd-pipeline.yml         <-- (Plus tard) Appelle "release" et "deploy"
 ├─ 📁 build/
 │   ├─ 📄 lint.yml
 │   └─ 📄 package.yml         <-- (Plus tard) Pour zipper le pbip
 ├─ 📁 release/
 │   └─ 📄 publish-artifact.yml <-- (Plus tard) Pour pousser dans l'Artifact Registry ADO
 └─ 📁 deploy/
     └─ 📄 deploy-workspace.yml <-- (Plus tard) Pour déployer sur Power BI Service