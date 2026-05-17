\# Overview



This project contains three web applications built with Phoenix (Elixir), Node.js, and Python. Each app is deployed on Fly.io and displays metadata about the Fly Machine serving the request.



\# How machine data is fetched



All apps fetch machine metadata from Fly’s internal endpoint:



http://169.254.169.254/v1/metadata



This endpoint returns JSON containing:

\- machine id

\- machine name

\- image

\- created\_at

\- region

\- private ip

\- state



\# Phoenix app



Phoenix uses HTTPoison to fetch the metadata and Jason to decode it. Data is rendered using HEEx templates.



\# Node app



Node uses Express and fetch/axios to call the same endpoint and render HTML.



\# Python app



Python uses Flask to fetch metadata and render HTML.



\# Deployment



All apps were deployed using Fly.io CLI.



URLs:

\- https://176656-phoenix.fly.dev

\- https://176656-node.fly.dev

\- https://176656-python.fly.dev

