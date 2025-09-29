package com.emirhg.gestionebiblioteca.dao;

import com.emirhg.gestionebiblioteca.config.ConnectionDataBase;
import com.emirhg.gestionebiblioteca.model.Genere;
import com.emirhg.gestionebiblioteca.model.Libro;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/*
  - DAO (Data Access Object) per l'entità Libro
    Questa classe ha la responsabilità di eseguire operazioni CRUD e ricerche sul database:
    Si esegue un mappeo dei ResultSet in oggetti Libro e Genere.
    
    Implementazioni di JDBC puro

    NOTA IMPORTANTE:
    Si implementa try-with-resourses per chiudere automaticamente Connection,
    PreparedSetatement, Statement e ResultSet
        
*/


public class LibroDAO implements Repositorio<Libro> { 
        
    
    // SQL base (LEFT JOIN perche genere_id potrebbe essere null)
    private static final String SELECT_BASE = """
        SELECT l.libro_id, l.titolo, l.autore, l.isbn, l.data_pubblicazione,
               l.editoriale, l.edizione, l.lingua, l.descrizione, l.cover_url,
               l.genere_id, g.nome AS genere
        FROM libro l
        LEFT JOIN genere g ON l.genere_id = g.id
        """;
    
    // Query per elenco completo (ordine crescente per id)
    private static final String SELECT_ALL = SELECT_BASE + " ORDER BY l.libro_id ASC";
    // Query per ricerca per id
    private static final String SELECT_BY_ID = SELECT_BASE + " WHERE l.libro_id = ?";
    // Query per ricerca LIKE (implementato con metoto like())
    private static final String SELECT_BY_TITOLO = SELECT_BASE + " WHERE l.titolo LIKE ? ORDER BY l.titolo";
    private static final String SELECT_BY_AUTORE = SELECT_BASE + " WHERE l.autore LIKE ? ORDER BY l.autore";
  
    // INSERT con tutti i campi - se genere_id è null, si gestisce a monte
    private static final String INSERT_SQL = """
        INSERT INTO libro
          (titolo, autore, isbn, data_pubblicazione, editoriale,
           edizione, lingua, descrizione, cover_url, genere_id)
        VALUES (?,?,?,?,?,?,?,?,?,?)
        """;
    
    // UPDATE completo - richiede libro_id, posizionato nell'ultimia posizione
    private static final String UPDATE_SQL = """
        UPDATE libro SET
          titolo=?, autore=?, isbn=?, data_pubblicazione=?, editoriale=?,
          edizione=?, lingua=?, descrizione=?, cover_url=?, genere_id=?
        WHERE libro_id=?
        """;
    
    // DELETE per id
    private static final String DELETE_SQL = "DELETE FROM libro WHERE libro_id=?";

    /*metodo private per ottenere una Connection dal pool centralizzato.
    Viene utilizzato su tutti i metodi di accesso ai dati.
    */
    private Connection getConnection() throws SQLException {
        return ConnectionDataBase.getConnection();
    }
    
    
    // Restituisci tutti i libri
    @Override
    public List<Libro> listar() {

        List<Libro> libri = new ArrayList<>();

        //query per visualizzare tutti i libri
        try (Connection conn = getConnection(); Statement stmt = conn.createStatement(); ResultSet rs = stmt.executeQuery(SELECT_ALL)) {

            //iteriamo con un while, per mappare ogni registro del database
            // creiamo un oggeto libro e lo salviamo alla lista libro
            while (rs.next()) {
                Libro libro = createLibro(rs);                
                libri.add(libro);

            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return libri;

    }
    
    
    //Trova un libbro per id, e se non essite restituisce null
    @Override
    public Libro findById(int id) {
        Libro libro = null;

        
        try (Connection conn = getConnection(); PreparedStatement stmt = conn.prepareStatement(SELECT_BY_ID)) {

            stmt.setInt(1, id);
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    libro = createLibro(rs);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return libro;
    }
    
    
    /*
    Realizza un INSERT di un nuovo libro. Restituisce numero di righe inserite(1 se ok)
    Lancia un RuntimeException se il valore ISBN è duplicato    
    */

    @Override
    public int creare(Libro libro) {
        //serve per validare
        int result=0;        

        try (Connection conn = getConnection(); PreparedStatement stmt = conn.prepareStatement(INSERT_SQL)) {
            
            //Collegamenti dei parametri nell'ordine della INSERT
            stmt.setString(1, libro.getTitolo());
            stmt.setString(2, libro.getAutore());
            stmt.setString(3, libro.getIsbn());
            
            // Implementazione di LocalDate con setObject
            stmt.setObject(4, libro.getDataPubblicazione());            
            stmt.setString(5, libro.getEditoriale());
            stmt.setInt(6, libro.getEdizione());
            stmt.setString(7, libro.getLingua());
            stmt.setString(8, libro.getDescrizione());
            stmt.setString(9, libro.getCoverUrl());
            
            stmt.setInt(10, libro.getGenere().getId());
            

            result = stmt.executeUpdate();
            if (result == 0) {
                throw new SQLException("Non si ha inserito nessun registro");
            }

        } catch (SQLIntegrityConstraintViolationException dup) {
            // ISBN ripetuto (unique)
            throw new RuntimeException("ISBN duplicado: " + libro.getIsbn(), dup);

        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        
        return result;
    }
    
    
    /*
    Nota: modificare e creare potevano essere implementati in un solo metodo, 
    valitando se id > 0. Ma per finalità didattica ho implementato i metodi separatamente
    
    -----
    Modifica un libro essitente (UPDATE). Restituisce numero di righe aggiornate.   
    
    
    */
    
    
     @Override
    public int modificare(Libro libro) {
        //serve per validare
        int result=0;      
        
        try (Connection conn = getConnection(); PreparedStatement stmt = conn.prepareStatement(UPDATE_SQL)) {
            stmt.setString(1, libro.getTitolo());
            stmt.setString(2, libro.getAutore());
            stmt.setString(3, libro.getIsbn());
            stmt.setObject(4, libro.getDataPubblicazione());
            stmt.setString(5, libro.getEditoriale());
            stmt.setInt(6, libro.getEdizione());
            stmt.setString(7, libro.getLingua());
            stmt.setString(8, libro.getDescrizione());
            stmt.setString(9, libro.getCoverUrl());
            stmt.setInt(10, libro.getGenere().getId());            
            
            //si aggunge un index per WHERE libro_id=?
            stmt.setInt(11, libro.getId());
            

            result = stmt.executeUpdate();
            if (result == 0) {
                throw new SQLException("Non si è aggiornato nessun registro");
            }

        } catch (SQLIntegrityConstraintViolationException dup) {            
            throw new RuntimeException("ISBN duplicado: " + libro.getIsbn(), dup);

        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        
        return result;
    }
    
    
    
    /*
    Elimina un libro per id. Restituisce numero di righe che sono state rimosse.
    */

    @Override
    public int delete(int id) {
        int result = 0;
        try (Connection conn = getConnection(); PreparedStatement stmt = conn.prepareStatement(DELETE_SQL)) {
            stmt.setInt(1, id);            
            result = stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return result;
    }

    
    
    /*
    Questo metodo fa una mappatrua di una riga del ResultSet in un oggeto Libro + Genere
    
    NOTA:
    rs.getObject("data_pubblicazione", LocalDate.class)
    richiede driver    
    */
    
    
    private Libro createLibro(ResultSet rs) throws SQLException {
        Libro libro = new Libro();
        libro.setId(rs.getInt("libro_id"));
        libro.setTitolo(rs.getString("titolo"));
        libro.setAutore(rs.getString("autore"));
        libro.setIsbn(rs.getString("isbn"));
        libro.setDataPubblicazione(rs.getObject("data_pubblicazione", java.time.LocalDate.class));
        libro.setEditoriale(rs.getString("editoriale"));
        libro.setEdizione(rs.getInt("edizione"));
        libro.setLingua(rs.getString("lingua"));
        libro.setDescrizione(rs.getString("descrizione"));
        libro.setCoverUrl(rs.getString("cover_url"));
        
        Genere genere = new Genere();
        genere.setId(rs.getInt("genere_id"));
        genere.setNome(rs.getString("genere"));
        libro.setGenere(genere);

        return libro;
    }

    
    
    
    // ----------------------------------------- RICERCA -----------------------------------------
    
    
    //Ricerca per titolo utilizando la senteza LIKE %q%
    @Override
    public List<Libro> findByTitolo(String q) {
        List<Libro> out = new ArrayList<>();
        try (Connection conn = getConnection(); PreparedStatement stmt = conn.prepareStatement(SELECT_BY_TITOLO)) {
            stmt.setString(1, like(q));
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    out.add(createLibro(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return out;
    }
    
    
    //Ricerca per autore utilizando la senteza LIKE %q%
    @Override
    public List<Libro> findByAutore(String q) {
        List<Libro> out = new ArrayList<>();
        try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(SELECT_BY_AUTORE)) {
            ps.setString(1, like(q));
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    out.add(createLibro(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return out;
    }

    
    
    /*
    Questo metodo costruisce il pattern per la ricerca LIKE:
    che aiuta alla ricerca per cercare se "contiene"    
    */
    private static String like(String q) {
        if (q == null) {
            return "%"; //qualsiasi secuenza de caratteri
        }

        q = q.trim(); //cancella gli spazi
        if (q.isEmpty()) {
            return "%";
        }

        return "%" + q + "%"; 
    }

}
