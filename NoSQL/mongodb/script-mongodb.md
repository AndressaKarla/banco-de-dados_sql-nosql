# Clicar em "Open MongoDB shell"

## criar e selecionar o banco de dados criado que somente será apresentado quando tiver dados inseridos
```
use banco
```

## criar coleção
```
db.createCollection("contas") 
```
Resultado:
> { ok: 1}

## verificar se a coleção foi criada
```
db.contas 
```
Resultado:
> banco.contas

## inserir dados em um documento/registro na coleção
```
db.contas.insertOne({ id: 1, titular: "João da Silva", saldo: 15000.00, ativa: true })
```
Resultado:
> {
>
>       acknowledged: true,
>       insertedId: ObjectId('69a ... 4d0')
>
> }	       

```
db.contas.insertOne({ id: 2, titular: "Isabela Lopes", saldo: 23000.00, ativa: true })
```
Resultado:
> {
>
>       acknowledged: true,
>       insertedId: ObjectId('69a ... 4cf')
>
> }	

## apresentar banco e coleção que teve dados inseridos
- clicar em "Refresh databases" 

Resultado:
> banco > contas

## apresentar todos os campos de todos os documentos/registros da coleção ordenados por padrão pelo campo "id" de forma crescente "sort({ id: 1})" (do menor para o maior)
```
db.contas.find()
```
        
## não apresentar somente "_id" e apresentar alguns campos de todos os documentos/registros da coleção
```
db.contas.find({}, { _id: 0, titular: 1, saldo: 1 })
```

## apresentar todos os campos de parte dos registros da coleção
### apresentar titular que contém a letra "i" minúscula ou maiúscula [2º "i" - não case-sensitive]
```
db.contas.find({ titular: /i/i })
```
### apresentar titular que começa com a letra "i" minúscula ou maiúscula [2º "i" - não case-sensitive]
```
db.contas.find({ titular: /^i/i }) 
```

## alterar alguns dados em um documento/registro na coleção
```
db.contas.updateOne({ id: 1 }, { $set: { saldo: 90000.50 } })
```
Resultado:
> {
>
>       acknowledged: true,
>       insertedId: null,
>       matchedCount: 1,
>       modifiedCount: 1,
>       upsertedCount: 0
>
> }	

## apresentar uma determinada quantidade de documentos/registros da coleção
```
db.contas.find().limit(1)
```

## apresentar todos os documentos/registros da coleção ordenados por um determinado campo de forma decrescente "-1" (do maior para o menor)
```
db.contas.find().sort({ id: -1})
```

## criar coleção com simulação de relacionamentos
```
db.createCollection("transferencias") 
```
Resultado:
> { ok: 1}

## inserir manualmente data e hora com +3h "new Date("YYYY-MM-DDTHH:mm:ss.000Z")" (UTC - Horário Universal) -> -3h (BRT - Horário de Brasília)
### 2026-03-05T14:20:00.000+00:00 (UTC) -> 11:20:00 (BRT) 
```
db.transferencias.insertOne({ id: 1, conta_origem_id: 1, conta_destino_id: 2, valor: 5000.01, data_hora: new Date("2026-03-05T14:20:00.000Z"), autenticada: true })
```
Resultado:
> {
>
>       acknowledged: true,
>       insertedId: ObjectId('69a ... c29')
>
> }	
        
## inserir automaticamente data e hora com +3h "new Date()" (UTC - Horário Universal) -> -3h (BRT - Horário de Brasília)
### 2026-03-05T14:26:48.801+00:00 (UTC) -> 11:26:48 (BRT)
```
db.transferencias.insertOne({ id: 2, conta_origem_id: 2, conta_destino_id: 1, valor: 10.00, data_hora: new Date(), autenticada: false })
```
Resultado:
> {
>
>       acknowledged: true,
>       insertedId: ObjectId('69a ... c2a')
>
> }	

```
db.transferencias.find()
```

## apresentar alguns campos (por meio de "$project") de documentos/registros relacionados em coleções por meio de "aggregate" e "$lookup" 
### 1 documento
```
db.transferencias.aggregate({ ... })
```

### 2+ documentos/registros
```
db.transferencias.aggregate([ { $lookup: { localField: 'conta_origem_id', from: 'contas', foreignField: 'id', as: 'origem' } }, { $lookup: { localField: 'conta_destino_id', from: 'contas', foreignField: 'id', as: 'destino' } }, { $project: { _id: 0, id: 1, valor: 1, data_hora: 1, autenticada: 1, 'origem.titular': 1, 'destino.titular': 1 } } ])
```
Resultado:
>   {
>
>       id: 1,
>       valor: Decimal128('5000.01'),
>       data_hora: 2026-03-05T14:20:00.000Z,
>       autenticada: true,
>       origem: [
>           {
>               titular: 'João da Silva'
>           }
>       ],
>       destino: [
>           {
>               titular: 'Isabela Lopes'
>           }
>       ]
>   }
>
>   {
>    
>       id: 2,
>       valor: 10,
>       data_hora: 2026-03-05T14:26:48.801Z,
>       autenticada: false,
>       origem: [
>           {
>               titular: 'Isabela Lopes'
>           }
>       ],
>       destino: [
>           {
>               titular: 'João da Silva'
>           }
>       ]
>   }

## excluir um documento/registro da coleção
```
db.contas.deleteOne({ id: 2 })
```
Resultado:
>   {
>    
>       acknowledged: true,
>       deleteCount: 1
>
>   }