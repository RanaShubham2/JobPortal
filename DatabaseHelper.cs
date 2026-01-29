using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace JobPortal
{
    public static class DatabaseHelper
    {
        private static string connectionString = ConfigurationManager.ConnectionStrings["JobPortalDB"].ConnectionString;

        // Execute SELECT query and return DataTable
        public static DataTable ExecuteQuery(string query, params SqlParameter[] parameters)
        {
            DataTable dt = new DataTable();

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    if (parameters != null && parameters.Length > 0)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }

                    try
                    {
                        SqlDataAdapter da = new SqlDataAdapter(cmd);
                        da.Fill(dt);
                    }
                    catch (Exception ex)
                    {
                        // Log error (you can implement logging)
                        throw new Exception("Database query error: " + ex.Message, ex);
                    }
                }
            }

            return dt;
        }

        // Execute INSERT, UPDATE, DELETE queries
        public static int ExecuteNonQuery(string query, params SqlParameter[] parameters)
        {
            int rowsAffected = 0;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    if (parameters != null && parameters.Length > 0)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }

                    try
                    {
                        conn.Open();
                        rowsAffected = cmd.ExecuteNonQuery();
                    }
                    catch (Exception ex)
                    {
                        throw new Exception("Database non-query error: " + ex.Message, ex);
                    }
                }
            }

            return rowsAffected;
        }

        // Execute scalar query (returns single value)
        public static object ExecuteScalar(string query, params SqlParameter[] parameters)
        {
            object result = null;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    if (parameters != null && parameters.Length > 0)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }

                    try
                    {
                        conn.Open();
                        result = cmd.ExecuteScalar();
                    }
                    catch (Exception ex)
                    {
                        throw new Exception("Database scalar error: " + ex.Message, ex);
                    }
                }
            }

            return result;
        }

        // Check if record exists
        public static bool RecordExists(string query, params SqlParameter[] parameters)
        {
            object result = ExecuteScalar(query, parameters);
            return result != null && Convert.ToInt32(result) > 0;
        }

        // Get single value as string
        public static string GetString(string query, params SqlParameter[] parameters)
        {
            object result = ExecuteScalar(query, parameters);
            return result != null ? result.ToString() : string.Empty;
        }

        // Get single value as integer
        public static int GetInt(string query, params SqlParameter[] parameters)
        {
            object result = ExecuteScalar(query, parameters);
            return result != null ? Convert.ToInt32(result) : 0;
        }
    }
}