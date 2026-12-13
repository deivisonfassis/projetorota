

## 1. Premissas e limites

| # | Premissa / Limite |
|---|---|
| 1 | O aplicativo apresenta a localização dos veículos com base nos dados recebidos de dispositivos GPS ou de uma integração autorizada. |
| 2 | O aplicativo não consegue determinar sozinho a localização dos ônibus. |
| 3 | Horários programados e previsões calculadas em tempo real são informações diferentes e devem ser identificadas separadamente. |
| 4 | Quando os dados estiverem desatualizados ou indisponíveis, o sistema deverá informar essa condição ao passageiro. |
| 5 | Funcionalidades que dependam de integração com empresas ou órgãos gestores somente poderão operar quando a integração estiver disponível. |

## 2. Requisitos funcionais

Os requisitos funcionais descrevem os serviços e comportamentos que o sistema deverá oferecer.

| ID | Requisito | Descrição | Prioridade |
|---|---|---|---|
| RF01 | Cadastro de usuário | O sistema deve permitir que o passageiro crie uma conta informando os dados obrigatórios. | Should |
| RF02 | Validação de cadastro | O sistema deve validar os campos obrigatórios e impedir o cadastro com e-mail já utilizado. | Must |
| RF03 | Autenticação | O sistema deve permitir que o usuário acesse sua conta por meio de credenciais válidas. | Must |
| RF04 | Encerramento de sessão | O sistema deve permitir que o usuário encerre sua sessão. | Should |
| RF05 | Recuperação de senha | O sistema deve oferecer um processo seguro para recuperação ou redefinição de senha. | Should |
| RF06 | Consulta de linhas | O sistema deve permitir a consulta das linhas cadastradas e ativas. | Must |
| RF07 | Pesquisa de linhas | O sistema deve permitir pesquisar linhas por código, nome, origem ou destino, conforme os dados disponíveis. | Must |
| RF08 | Detalhes da linha | O sistema deve apresentar os detalhes de uma linha selecionada. | Must |
| RF09 | Consulta de itinerário | O sistema deve apresentar o itinerário e o sentido de operação da linha selecionada. | Must |
| RF10 | Visualização de mapa | O sistema deve exibir um mapa com os elementos de transporte disponíveis, como veículos e pontos de parada. | Must |
| RF11 | Localização dos ônibus | O sistema deve apresentar a posição mais recente recebida para os veículos monitorados. | Must |
| RF12 | Atualização de localização | O sistema deve atualizar as posições dos veículos à medida que novos dados GPS válidos forem recebidos. | Must |
| RF13 | Identificação do veículo | O sistema deve permitir identificar a linha e o veículo associados a uma posição exibida, quando esses dados estiverem disponíveis. | Should |
| RF14 | Consulta de pontos de parada | O sistema deve permitir consultar os pontos de parada cadastrados. | Must |
| RF15 | Pontos próximos | O sistema deve permitir localizar pontos de parada próximos à posição informada pelo passageiro, mediante autorização de localização. | Should |
| RF16 | Detalhes do ponto | O sistema deve apresentar informações disponíveis sobre o ponto de parada selecionado. | Should |
| RF17 | Consulta de previsão de chegada | O sistema deve apresentar uma estimativa de chegada do ônibus ao ponto quando houver dados suficientes para calculá-la. | Must |
| RF18 | Identificação da previsão | O sistema deve informar quando a previsão for estimada e indicar sua atualização ou indisponibilidade. | Must |
| RF19 | Consulta de horários programados | O sistema deve apresentar horários programados quando esses dados forem fornecidos pela fonte responsável. | Could |
| RF20 | Favoritar linha | O sistema deve permitir que o passageiro autenticado adicione uma linha aos favoritos. | Should |
| RF21 | Favoritar ponto | O sistema deve permitir que o passageiro autenticado adicione um ponto de parada aos favoritos. | Should |
| RF22 | Consultar favoritos | O sistema deve permitir consultar as linhas e os pontos salvos como favoritos. | Should |
| RF23 | Remover favorito | O sistema deve permitir remover uma linha ou um ponto da lista de favoritos. | Should |
| RF24 | Consultar notificações | O sistema deve permitir que o passageiro consulte as notificações recebidas. | Could |
| RF25 | Marcar notificação como lida | O sistema deve permitir marcar uma notificação como lida. | Could |
| RF26 | Configurar notificações | O sistema deve permitir configurar preferências de recebimento de notificações, quando esse recurso estiver habilitado. | Could |
| RF27 | Consultar alertas de serviço | O sistema deve apresentar alertas relacionados a linhas ou ao serviço de transporte. | Should |
| RF28 | Exibir situação do serviço | O sistema deve indicar quando uma linha, itinerário, ponto ou veículo estiver inativo ou indisponível, conforme os dados recebidos. | Should |
| RF29 | Receber dados GPS | O backend deve receber dados de localização de dispositivos ou integrações autorizadas. | Must |
| RF30 | Validar dados GPS | O sistema deve validar a identificação do veículo, as coordenadas e a data/hora antes de aceitar uma posição. | Must |
| RF31 | Registrar histórico GPS | O sistema deve armazenar o histórico de posições conforme a política de retenção definida. | Should |
| RF32 | Gerenciar dados operacionais | O sistema deve permitir que perfis administrativos autorizados mantenham linhas, veículos, pontos e itinerários. | Should |
| RF33 | Consultar dados atualizados | O sistema deve disponibilizar ao passageiro os dados operacionais mais recentes recebidos e indicar quando não houver atualização válida. | Must |

### 2.1. Legenda de prioridade (requisitos funcionais)

| Prioridade | Significado |
|---|---|
| Must | Essencial para o funcionamento do MVP. |
| Should | Importante, mas pode ser implementado após as funções essenciais. |
| Could | Desejável, podendo ficar para uma versão futura. |

## 3. Requisitos não funcionais

Os requisitos não funcionais definem critérios de qualidade, segurança, desempenho e operação do sistema.

| ID | Categoria | Requisito | Critério ou descrição |
|---|---|---|---|
| RNF01 | Desempenho | Tempo de resposta | Consultas comuns devem responder, como meta inicial, em até 3 segundos em condições normais de rede e carga. |
| RNF02 | Desempenho | Atualização de posições | O sistema deve processar e disponibilizar novas posições GPS em tempo compatível com o acompanhamento em tempo real. |
| RNF03 | Desempenho | Consultas geográficas | Consultas de pontos próximos devem utilizar índices geográficos para evitar varreduras desnecessárias. |
| RNF04 | Escalabilidade | Crescimento de usuários | A arquitetura deve permitir aumentar a capacidade de atendimento sem exigir reescrita integral do sistema. |
| RNF05 | Escalabilidade | Volume de posições | O armazenamento de posições GPS deve suportar crescimento contínuo e permitir política de retenção ou particionamento. |
| RNF06 | Disponibilidade | Disponibilidade do serviço | O backend deve buscar alta disponibilidade; a meta operacional deverá ser definida e monitorada na implantação. |
| RNF07 | Confiabilidade | Integridade dos dados | O sistema deve impedir que dados inválidos ou incompletos sejam tratados como posições confiáveis. |
| RNF08 | Confiabilidade | Indicação de desatualização | O sistema deve informar quando a última posição recebida ultrapassar o limite de atualidade configurado. |
| RNF09 | Confiabilidade | Tratamento de falhas | Falhas de rede ou de integração não devem encerrar inesperadamente o aplicativo. |
| RNF10 | Segurança | Comunicação segura | A comunicação entre aplicativo, backend e integrações deve utilizar HTTPS/TLS. |
| RNF11 | Segurança | Armazenamento de senhas | Senhas devem ser armazenadas somente como hashes produzidos por algoritmo apropriado, com salt. |
| RNF12 | Segurança | Autorização | Recursos restritos devem exigir autenticação e autorização compatíveis com o perfil do usuário. |
| RNF13 | Segurança | Proteção de credenciais | Tokens e credenciais devem ser armazenados e transmitidos de forma segura. |
| RNF14 | Segurança | Validação de entradas | Entradas recebidas pelo sistema devem ser validadas para reduzir riscos de injeção e dados malformados. |
| RNF15 | Segurança | Registro de eventos | Eventos relevantes de autenticação e operação administrativa devem ser registrados sem expor senhas ou segredos. |
| RNF16 | Privacidade | Minimização de dados | O sistema deve coletar somente os dados pessoais necessários à prestação do serviço. |
| RNF17 | Privacidade | Consentimento de localização | O acesso à localização do passageiro deve depender de permissão explícita do sistema operacional e finalidade informada. |
| RNF18 | Privacidade | Direitos do titular | O sistema deve oferecer meios para atender solicitações aplicáveis de acesso, correção e exclusão de dados pessoais. |
| RNF19 | Privacidade | Retenção | Dados pessoais e históricos devem possuir prazos e critérios de retenção definidos. |
| RNF20 | Usabilidade | Facilidade de uso | As funções principais devem ser acessíveis por fluxos simples e consistentes. |
| RNF21 | Usabilidade | Linguagem | A interface deve utilizar português claro e termos compreensíveis aos passageiros. |
| RNF22 | Usabilidade | Feedback | O aplicativo deve apresentar mensagens claras para carregamento, ausência de resultados, erros e indisponibilidade. |
| RNF23 | Acessibilidade | Contraste e legibilidade | Textos, ícones e controles devem manter contraste e tamanho adequados. |
| RNF24 | Acessibilidade | Tecnologias assistivas | As telas principais devem oferecer rótulos e estrutura compatíveis com leitores de tela. |
| RNF25 | Compatibilidade | Plataformas móveis | O aplicativo deve ser desenvolvido para as versões de Android e iOS definidas no planejamento técnico. |
| RNF26 | Compatibilidade | Diferentes telas | A interface deve adaptar-se a diferentes tamanhos e resoluções de tela. |
| RNF27 | Manutenibilidade | Organização do código | O código deve ser modular, documentado e seguir padrões definidos pela equipe. |
| RNF28 | Manutenibilidade | Testabilidade | O sistema deve permitir testes automatizados das regras de negócio, APIs e componentes principais. |

## 4. Regras de negócio

As regras de negócio estabelecem restrições e condições que devem ser respeitadas pelo BusTrack.

### 4.1. Regras gerais

| ID | Regra de negócio | Descrição |
|---|---|---|
| RN01 | Dados cadastrados | Somente linhas, veículos, pontos e itinerários cadastrados e ativos devem ser apresentados como disponíveis. |
| RN02 | Identificação de linha | Cada linha deve possuir um código identificador único dentro da empresa responsável. |
| RN03 | Vínculo do veículo | Cada veículo operacional deve estar associado a uma linha válida, conforme a configuração do serviço. |
| RN04 | Vínculo empresarial | Uma linha deve estar associada à empresa responsável quando essa informação fizer parte da operação cadastrada. |
| RN05 | Dados obrigatórios | Registros não podem ser criados sem os campos obrigatórios definidos para sua entidade. |
| RN06 | Situação de cadastro | Registros inativos não devem ser oferecidos como opções operacionais, mas podem permanecer armazenados para histórico e auditoria. |

### 4.2. Regras de localização GPS

| ID | Regra de negócio | Descrição |
|---|---|---|
| RN07 | Origem autorizada | Somente dispositivos ou integrações autorizados podem transmitir posições GPS para o sistema. |
| RN08 | Identificação do veículo | Toda posição recebida deve estar associada a um veículo cadastrado e reconhecido. |
| RN09 | Validade das coordenadas | Latitude e longitude devem respeitar os limites geográficos válidos. |
| RN10 | Data e hora da posição | Toda posição deve possuir data e hora de referência para permitir avaliar sua atualidade. |
| RN11 | Rejeição de dados inválidos | Posições com coordenadas inválidas, veículo desconhecido ou dados obrigatórios ausentes devem ser rejeitadas. |
| RN12 | Posição mais recente | A localização apresentada como atual deve corresponder à posição válida mais recente recebida para o veículo. |
| RN13 | Posição desatualizada | Quando a posição ultrapassar o limite de atualização configurado, o sistema deve identificá-la como desatualizada ou indisponível. |

### 4.3. Regras de linhas e itinerários

| ID | Regra de negócio | Descrição |
|---|---|---|
| RN14 | Linha ativa | Somente linhas ativas devem ser apresentadas como opções em operação. |
| RN15 | Itinerário associado | Todo itinerário deve estar vinculado a uma linha cadastrada. |
| RN16 | Sequência de paradas | As paradas de um itinerário devem possuir uma ordem definida e não repetida dentro daquele itinerário. |
| RN17 | Ponto cadastrado | Uma parada de itinerário deve referenciar um ponto de parada existente. |
| RN18 | Múltiplos itinerários | Uma linha pode possuir mais de um itinerário, por exemplo, para sentidos ou variantes diferentes. |
| RN19 | Alterações de itinerário | Alterações no trajeto devem ser refletidas nas consultas após a atualização dos dados operacionais. |

### 4.4. Regras de previsão de chegada

| ID | Regra de negócio | Descrição |
|---|---|---|
| RN20 | Fonte da previsão | A previsão de chegada deve ser calculada com base em dados operacionais disponíveis, como posição do veículo e itinerário. |
| RN21 | Disponibilidade de dados | O sistema somente deve apresentar previsão quando houver dados suficientes e válidos para o cálculo. |
| RN22 | Identificação de estimativa | Toda previsão calculada deve ser identificada como estimativa, não como horário garantido. |
| RN23 | Atualização da previsão | A previsão deve ser recalculada quando houver atualização relevante da posição ou dos dados utilizados no cálculo. |
| RN24 | Dados insuficientes | Se não houver dados suficientes, o sistema deve informar que a previsão está indisponível. |
| RN25 | Horário programado | Horários programados devem ser apresentados separadamente das previsões calculadas em tempo real. |

### 4.5. Regras de pontos de parada

| ID | Regra de negócio | Descrição |
|---|---|---|
| RN26 | Identificação do ponto | Cada ponto de parada deve possuir identificador único no banco de dados. |
| RN27 | Localização do ponto | Um ponto disponível para consulta geográfica deve possuir coordenadas válidas. |
| RN28 | Ponto ativo | Somente pontos ativos devem ser apresentados como pontos de embarque disponíveis. |
| RN29 | Associação ao itinerário | Um ponto pode estar associado a vários itinerários. |
| RN30 | Ordenação | A ordem de passagem pelos pontos deve ser determinada pelo vínculo entre itinerário e parada. |
| RN31 | Busca por proximidade | A consulta de pontos próximos deve considerar a distância geográfica entre a localização de referência e os pontos cadastrados. |

### 4.6. Regras de favoritos

| ID | Regra de negócio | Descrição |
|---|---|---|
| RN32 | Usuário autenticado | Somente usuários autenticados podem salvar favoritos vinculados à conta. |
| RN33 | Tipo de favorito | Cada registro de favorito deve representar uma linha ou um ponto de parada, nunca ambos simultaneamente. |
| RN34 | Não duplicidade | O mesmo usuário não pode cadastrar duas vezes a mesma linha ou o mesmo ponto como favorito. |
| RN35 | Remoção de favorito | A remoção de um favorito não deve excluir a linha ou o ponto original do cadastro operacional. |

### 4.7. Regras de notificações

| ID | Regra de negócio | Descrição |
|---|---|---|
| RN36 | Destinatário | Toda notificação direcionada a uma conta deve estar associada a um usuário existente. |
| RN37 | Preferências | O envio de notificações deve respeitar as preferências configuradas pelo usuário e as permissões do dispositivo. |
| RN38 | Conteúdo | A notificação deve apresentar título e mensagem compreensíveis. |
| RN39 | Estado de leitura | O sistema deve manter o estado de leitura de cada notificação quando houver suporte a esse recurso. |
| RN40 | Relevância | Notificações operacionais devem estar relacionadas a linhas, pontos ou serviços relevantes para o destinatário. |
| RN41 | Falha no envio | Falhas no serviço de envio não devem invalidar o alerta ou evento operacional que originou a notificação. |

### 4.8. Regras de segurança e privacidade

| ID | Regra de negócio | Descrição |
|---|---|---|
| RN42 | Senhas protegidas | Senhas nunca devem ser armazenadas em texto puro. |
| RN43 | Acesso a dados pessoais | Cada usuário somente pode consultar ou alterar os dados pessoais de sua própria conta, salvo permissões administrativas autorizadas. |
| RN44 | Permissão de localização | A localização do passageiro somente deve ser acessada após a concessão da permissão correspondente. |
| RN45 | Uso limitado | Dados pessoais devem ser utilizados para finalidades informadas e compatíveis com o serviço. |
| RN46 | Acesso administrativo | Operações de administração devem ser restritas a usuários autorizados e registradas quando aplicável. |
| RN47 | Retenção e exclusão | Dados pessoais e históricos devem ser mantidos e eliminados conforme a política de retenção e as obrigações legais aplicáveis. |

## 5. Critérios de aceitação do MVP

Os critérios abaixo permitem verificar se as principais funcionalidades do MVP estão funcionando.

| ID | Critério de aceitação | Resultado esperado |
|---|---|---|
| CA01 | Consultar linhas | O passageiro consegue visualizar e pesquisar linhas ativas cadastradas. |
| CA02 | Consultar itinerário | Ao selecionar uma linha, o passageiro consegue visualizar seu itinerário e a sequência de paradas disponível. |
| CA03 | Visualizar ônibus | Quando houver posições GPS válidas, o mapa apresenta os veículos monitorados em suas posições mais recentes. |
| CA04 | Informar dados desatualizados | Quando a posição de um veículo estiver antiga, o aplicativo sinaliza que a informação está desatualizada. |
| CA05 | Consultar pontos | O passageiro consegue visualizar os pontos de parada e, quando permitido, consultar os pontos próximos. |
| CA06 | Consultar previsão | O sistema apresenta uma estimativa quando houver dados suficientes e informa quando não for possível calculá-la. |
| CA07 | Gerenciar favoritos | O passageiro autenticado consegue adicionar, consultar e remover linhas ou pontos favoritos sem duplicidade. |

## 6. Priorização resumida do MVP

| Área | Requisitos principais | Prioridade |
|---|---|---|
| Linhas e itinerários | RF06, RF07, RF08, RF09 | Must |
| Mapa e localização | RF10, RF11, RF12, RF29, RF30 | Must |
| Pontos de parada | RF14, RF16 | Must |
| Previsão de chegada | RF17, RF18 | Must |
| Cadastro e autenticação | RF01, RF02, RF03 | Must |
| Favoritos | RF20, RF21, RF22, RF23 | Should |
| Alertas e notificações | RF24 a RF28 | Should/Could |
| Administração e histórico | RF31, RF32, RF33 | Should |

## 7. Rastreabilidade entre requisitos e regras de negócio

A tabela apresenta uma associação inicial entre grupos de requisitos funcionais e as regras que ajudam a implementá-los.

| Requisitos funcionais | Regras relacionadas |
|---|---|
| RF01 a RF05: Conta e autenticação | RN32, RN36, RN42, RN43, RN46, RN47 |
| RF06 a RF09: Linhas e itinerários | RN01 a RN06, RN14 a RN19 |
| RF10 a RF13: Mapa e localização | RN07 a RN13 |
| RF14 a RF16: Pontos de parada | RN26 a RN31 |
| RF17 a RF19: Previsão e horários | RN20 a RN25 |
| RF20 a RF23: Favoritos | RN32 a RN35 |
| RF24 a RF28: Notificações e alertas | RN36 a RN41 |
| RF29 a RF31: Integração e histórico GPS | RN07 a RN13, RN47 |
| RF32 a RF33: Administração e atualização | RN01 a RN06, RN13, RN19, RN46 |

