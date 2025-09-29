
package com.emirhg.gestionebiblioteca.model;
import java.time.LocalDate;


/*
    Class di modello Libro.
    Mappatura della tabella "libro"

    Questa class ha una relazione con Genere: genere_id

*/

public class Libro {
    private int id;
    private String titolo;
    private String autore;
    private String isbn;
    private LocalDate dataPubblicazione;
    private String editoriale;
    private int edizione;
    private String lingua;
    private String descrizione;
    private String coverUrl;
    private Genere genere;

    public Libro() {
    }

    public Libro(int id, String titolo, String autore, String autore1, String isbn, LocalDate dataPubblicazione, String editoriale, int edizione, String lingua, String descrizione, String coverUrl) {
        this.id = id;
        this.titolo = titolo;
        this.autore = autore;
        this.isbn = isbn;
        this.dataPubblicazione = dataPubblicazione;
        this.editoriale = editoriale;
        this.edizione = edizione;
        this.lingua = lingua;
        this.descrizione = descrizione;
        this.coverUrl = coverUrl;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitolo() {
        return titolo;
    }

    public void setTitolo(String titolo) {
        this.titolo = titolo;
    }

    public String getAutore() {
        return autore;
    }

    public void setAutore(String autore) {
        this.autore = autore;
    }

    public String getIsbn() {
        return isbn;
    }

    public void setIsbn(String isbn) {
        this.isbn = isbn;
    }

    public LocalDate getDataPubblicazione() {
        return dataPubblicazione;
    }

    public void setDataPubblicazione(LocalDate dataPubblicazione) {
        this.dataPubblicazione = dataPubblicazione;
    }

    public String getEditoriale() {
        return editoriale;
    }

    public void setEditoriale(String editoriale) {
        this.editoriale = editoriale;
    }

    public int getEdizione() {
        return edizione;
    }

    public void setEdizione(int edizione) {
        this.edizione = edizione;    }



    public String getLingua() {
        return lingua;
    }

    public void setLingua(String lingua) {
        this.lingua = lingua;
    }

    public String getDescrizione() {
        return descrizione;
    }

    public void setDescrizione(String descrizione) {
        this.descrizione = descrizione;
    }

    public String getCoverUrl() {
        return coverUrl;
    }

    public void setCoverUrl(String coverUrl) {
        this.coverUrl = coverUrl;
    }

    public Genere getGenere() {
        return genere;
    }

    public void setGenere(Genere genere) {
        this.genere = genere;
    }

    @Override
    public String toString() {
        return id + " |" +
                titolo + " | " +
                autore + " | " +
                isbn + " | " +
                dataPubblicazione + " | " +
                editoriale + " | " +
                edizione + " | " +
                lingua + " | " +
                descrizione + " | " +
                coverUrl + " | " +
                genere.getNome();
    }
    
    
    
}
