CREATE TABLE Usuario  
( 
 id_usuario INT PRIMARY KEY AUTO_INCREMENT,  
 nome VARCHAR,  
 email VARCHAR,  
 data_nascimento DATE,  
 Senha VARCHAR,  
 Created_at DATE,  
 updated_at DATE,  
 deleted_at DATETIME,  
 last_login DATETIME,  
); 

CREATE TABLE Destinos  
( 
 id_destino INT PRIMARY KEY AUTO_INCREMENT,  
 hora_saida DATETIME,  
 hora_chegada DATETIME,  
 linhas_destino_id INT,  
 usuario_id INT,  
); 

CREATE TABLE Linhas_Destinos  
( 
 id_linha_destino INT PRIMARY KEY,  
 parada INT,  
 linha INT,  
 destino_id INT,  
); 

CREATE TABLE agency 
( 
 agency_id INT PRIMARY KEY,  
 agency_name VARCHAR,  
 agency_url VARCHAR,  
 agency_timezone VARCHAR,  
 agency_lang VARCHAR,  
 agency_phone VARCHAR,  
 agency_fare_url VARCHAR,  
 agency_email VARCHAR,  
); 

CREATE TABLE Routes 
( 
 route_id INT PRIMARY KEY,  
 agency_id INT,  
  route_short_name VARCHAR,  
 route_long_name VARCHAR,  
 route_type INT,  
 route_url VARCHAR,  
); 

CREATE TABLE Trips  
( 
 route_id INT PRIMARY KEY,  
 service_id INT,  
 trip_id INT,  
  trip_headsign VARCHAR,  
 direction_id INT,  
 shape_id INT,  
); 

CREATE TABLE Stop_Times   
( 
 trips_id INT,  
 arrival_time TIME,  
 departure_time TIME,  
 stop_sequence INT,  
 stop_id INT,  
); 

CREATE TABLE Stops    
( 
 stop_id INT PRIMARY KEY,  
  stop_name INT,  
 stop_lat FLOAT,  
 stop_lon FLOAT,  
 stop_url VARCHAR,  
 location_type INT,  
); 

CREATE TABLE Calendar     
( 
 service_id INT PRIMARY KEY,  
 monday INT,  
 monday INT,  
 wednesday INT,  
 thursday INT,  
 friday INT,  
 saturday  INT,  
 start_date DATE,  
 end_date DATE,  
); 

CREATE TABLE Shapes       
( 
 shape_id INT PRIMARY KEY,  
  shape_pt_lat FLOAT,  
  shape_pt_lon FLOAT,  
 shape_pt_sequence INT,  
 shape_dist_traveled FLOAT,  
); 

ALTER TABLE Destinos  ADD FOREIGN KEY(linhas_destino_id) REFERENCES Linhas_Destinos  (linhas_destino_id)
ALTER TABLE Destinos  ADD FOREIGN KEY(usuario_id) REFERENCES Usuario  (usuario_id)
ALTER TABLE Linhas_Destinos  ADD FOREIGN KEY(parada) REFERENCES Stops    (parada)
ALTER TABLE Linhas_Destinos  ADD FOREIGN KEY(linha) REFERENCES Trips  (linha)
ALTER TABLE Linhas_Destinos  ADD FOREIGN KEY(destino_id) REFERENCES Destinos  (destino_id)
ALTER TABLE Routes ADD FOREIGN KEY(agency_id) REFERENCES agency (agency_id)
ALTER TABLE Stop_Times   ADD FOREIGN KEY(trips_id) REFERENCES Trips  (trips_id)
ALTER TABLE Stop_Times   ADD FOREIGN KEY(stop_id) REFERENCES Stops    (stop_id)
