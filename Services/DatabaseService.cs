using MySql.Data.MySqlClient;

public class DatabaseService
{
    private string connectionString =
        "server=localhost;database=CineTrackDB;uid=root;pwd=parola_ta;";

    public MySqlConnection GetConnection()
    {
        return new MySqlConnection(connectionString);
    }
}