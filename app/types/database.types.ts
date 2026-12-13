export type Json = string | number | boolean | null | { [key: string]: Json | undefined } | Json[];

export type Database = {
  public: {
    Tables: {
      basket_items: {
        Row: {
          basket_id: string;
          household_id: string;
          id: string;
          item_id: string;
          quantity: number;
        };
        ComputedFields: never;
        Insert: {
          basket_id: string;
          household_id: string;
          id?: string;
          item_id: string;
          quantity?: number;
        };
        Update: {
          basket_id?: string;
          household_id?: string;
          id?: string;
          item_id?: string;
          quantity?: number;
        };
        Relationships: [
          {
            foreignKeyName: "basket_items_basket_id_fkey";
            columns: ["basket_id"];
            isOneToOne: false;
            referencedRelation: "baskets";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "basket_items_basket_id_fkey";
            columns: ["basket_id"];
            isOneToOne: false;
            referencedRelation: "primary_list";
            referencedColumns: ["basket_id"];
          },
          {
            foreignKeyName: "basket_items_household_id_fkey";
            columns: ["household_id"];
            isOneToOne: false;
            referencedRelation: "households";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "basket_items_item_id_fkey";
            columns: ["item_id"];
            isOneToOne: false;
            referencedRelation: "items";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "basket_items_item_id_fkey";
            columns: ["item_id"];
            isOneToOne: false;
            referencedRelation: "primary_list";
            referencedColumns: ["item_id"];
          },
        ];
      };
      baskets: {
        Row: {
          household_id: string;
          id: string;
          store_id: string;
        };
        ComputedFields: never;
        Insert: {
          household_id: string;
          id?: string;
          store_id: string;
        };
        Update: {
          household_id?: string;
          id?: string;
          store_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "baskets_household_id_fkey";
            columns: ["household_id"];
            isOneToOne: false;
            referencedRelation: "households";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "baskets_store_id_fkey";
            columns: ["store_id"];
            isOneToOne: false;
            referencedRelation: "primary_list";
            referencedColumns: ["store_id"];
          },
          {
            foreignKeyName: "baskets_store_id_fkey";
            columns: ["store_id"];
            isOneToOne: false;
            referencedRelation: "stores";
            referencedColumns: ["id"];
          },
        ];
      };
      household_members: {
        Row: {
          display_name: string;
          household_id: string;
          user_id: string;
        };
        ComputedFields: never;
        Insert: {
          display_name: string;
          household_id: string;
          user_id: string;
        };
        Update: {
          display_name?: string;
          household_id?: string;
          user_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "household_members_household_id_fkey";
            columns: ["household_id"];
            isOneToOne: false;
            referencedRelation: "households";
            referencedColumns: ["id"];
          },
        ];
      };
      households: {
        Row: {
          id: string;
          name: string;
        };
        ComputedFields: never;
        Insert: {
          id?: string;
          name?: string;
        };
        Update: {
          id?: string;
          name?: string;
        };
        Relationships: [];
      };
      items: {
        Row: {
          household_id: string;
          id: string;
          name: string;
          status: string;
        };
        ComputedFields: never;
        Insert: {
          household_id: string;
          id?: string;
          name: string;
          status?: string;
        };
        Update: {
          household_id?: string;
          id?: string;
          name?: string;
          status?: string;
        };
        Relationships: [
          {
            foreignKeyName: "items_household_id_fkey";
            columns: ["household_id"];
            isOneToOne: false;
            referencedRelation: "households";
            referencedColumns: ["id"];
          },
        ];
      };
      ledger_entries: {
        Row: {
          created_at: string;
          household_id: string;
          id: string;
          store_id: string;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string;
          household_id: string;
          id?: string;
          store_id: string;
        };
        Update: {
          created_at?: string;
          household_id?: string;
          id?: string;
          store_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "ledger_entries_household_id_fkey";
            columns: ["household_id"];
            isOneToOne: false;
            referencedRelation: "households";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "ledger_entries_store_id_fkey";
            columns: ["store_id"];
            isOneToOne: false;
            referencedRelation: "primary_list";
            referencedColumns: ["store_id"];
          },
          {
            foreignKeyName: "ledger_entries_store_id_fkey";
            columns: ["store_id"];
            isOneToOne: false;
            referencedRelation: "stores";
            referencedColumns: ["id"];
          },
        ];
      };
      ledger_entry_items: {
        Row: {
          entry_id: string;
          household_id: string;
          id: string;
          item_id: string;
          quantity: number;
        };
        ComputedFields: never;
        Insert: {
          entry_id: string;
          household_id: string;
          id?: string;
          item_id: string;
          quantity?: number;
        };
        Update: {
          entry_id?: string;
          household_id?: string;
          id?: string;
          item_id?: string;
          quantity?: number;
        };
        Relationships: [
          {
            foreignKeyName: "ledger_entry_items_entry_id_fkey";
            columns: ["entry_id"];
            isOneToOne: false;
            referencedRelation: "ledger_entries";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "ledger_entry_items_household_id_fkey";
            columns: ["household_id"];
            isOneToOne: false;
            referencedRelation: "households";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "ledger_entry_items_item_id_fkey";
            columns: ["item_id"];
            isOneToOne: false;
            referencedRelation: "items";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "ledger_entry_items_item_id_fkey";
            columns: ["item_id"];
            isOneToOne: false;
            referencedRelation: "primary_list";
            referencedColumns: ["item_id"];
          },
        ];
      };
      list_items: {
        Row: {
          household_id: string;
          id: string;
          item_id: string;
          list_id: string;
        };
        ComputedFields: never;
        Insert: {
          household_id: string;
          id?: string;
          item_id: string;
          list_id: string;
        };
        Update: {
          household_id?: string;
          id?: string;
          item_id?: string;
          list_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "list_items_household_id_fkey";
            columns: ["household_id"];
            isOneToOne: false;
            referencedRelation: "households";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "list_items_item_id_fkey";
            columns: ["item_id"];
            isOneToOne: false;
            referencedRelation: "items";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "list_items_item_id_fkey";
            columns: ["item_id"];
            isOneToOne: false;
            referencedRelation: "primary_list";
            referencedColumns: ["item_id"];
          },
          {
            foreignKeyName: "list_items_list_id_fkey";
            columns: ["list_id"];
            isOneToOne: false;
            referencedRelation: "lists";
            referencedColumns: ["id"];
          },
        ];
      };
      lists: {
        Row: {
          household_id: string;
          id: string;
          name: string;
        };
        ComputedFields: never;
        Insert: {
          household_id: string;
          id?: string;
          name: string;
        };
        Update: {
          household_id?: string;
          id?: string;
          name?: string;
        };
        Relationships: [
          {
            foreignKeyName: "lists_household_id_fkey";
            columns: ["household_id"];
            isOneToOne: false;
            referencedRelation: "households";
            referencedColumns: ["id"];
          },
        ];
      };
      locations: {
        Row: {
          accuracy_m: number | null;
          household_id: string;
          id: string;
          location: unknown;
          store_id: string;
        };
        ComputedFields: never;
        Insert: {
          accuracy_m?: number | null;
          household_id: string;
          id?: string;
          location: unknown;
          store_id: string;
        };
        Update: {
          accuracy_m?: number | null;
          household_id?: string;
          id?: string;
          location?: unknown;
          store_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "locations_household_id_fkey";
            columns: ["household_id"];
            isOneToOne: false;
            referencedRelation: "households";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "locations_store_id_fkey";
            columns: ["store_id"];
            isOneToOne: false;
            referencedRelation: "primary_list";
            referencedColumns: ["store_id"];
          },
          {
            foreignKeyName: "locations_store_id_fkey";
            columns: ["store_id"];
            isOneToOne: false;
            referencedRelation: "stores";
            referencedColumns: ["id"];
          },
        ];
      };
      store_item_tags: {
        Row: {
          household_id: string;
          item_id: string;
          store_id: string;
        };
        ComputedFields: never;
        Insert: {
          household_id: string;
          item_id: string;
          store_id: string;
        };
        Update: {
          household_id?: string;
          item_id?: string;
          store_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "store_item_tags_household_id_fkey";
            columns: ["household_id"];
            isOneToOne: false;
            referencedRelation: "households";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "store_item_tags_item_id_fkey";
            columns: ["item_id"];
            isOneToOne: false;
            referencedRelation: "items";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "store_item_tags_item_id_fkey";
            columns: ["item_id"];
            isOneToOne: false;
            referencedRelation: "primary_list";
            referencedColumns: ["item_id"];
          },
          {
            foreignKeyName: "store_item_tags_store_id_fkey";
            columns: ["store_id"];
            isOneToOne: false;
            referencedRelation: "primary_list";
            referencedColumns: ["store_id"];
          },
          {
            foreignKeyName: "store_item_tags_store_id_fkey";
            columns: ["store_id"];
            isOneToOne: false;
            referencedRelation: "stores";
            referencedColumns: ["id"];
          },
        ];
      };
      stores: {
        Row: {
          household_id: string;
          id: string;
          name: string;
        };
        ComputedFields: never;
        Insert: {
          household_id: string;
          id?: string;
          name: string;
        };
        Update: {
          household_id?: string;
          id?: string;
          name?: string;
        };
        Relationships: [
          {
            foreignKeyName: "stores_household_id_fkey";
            columns: ["household_id"];
            isOneToOne: false;
            referencedRelation: "households";
            referencedColumns: ["id"];
          },
        ];
      };
    };
    Views: {
      primary_list: {
        Row: {
          basket_id: string | null;
          household_id: string;
          item_id: string;
          item_name: string;
          item_status: string;
          quantity: number | null;
          store_id: string | null;
          store_name: string | null;
        };
        ComputedFields: never;
        Relationships: [
          {
            foreignKeyName: "items_household_id_fkey";
            columns: ["household_id"];
            isOneToOne: false;
            referencedRelation: "households";
            referencedColumns: ["id"];
          },
        ];
      };
    };
    Functions: {
      nearby_stores: {
        Args: { accuracy?: number; lat: number; lng: number; radius_m?: number };
        Returns: {
          distance_m: number;
          id: string;
          name: string;
        }[];
      };
    };
    Enums: {
      [_ in never]: never;
    };
    CompositeTypes: {
      [_ in never]: never;
    };
  };
};

type DatabaseWithoutInternals = Omit<Database, "__InternalSupabase">;

type DefaultSchema = DatabaseWithoutInternals[Extract<keyof Database, "public">];

export type Tables<
  DefaultSchemaTableNameOrOptions extends
    | keyof (DefaultSchema["Tables"] & DefaultSchema["Views"])
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals;
  }
    ? keyof (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
        DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends { schema: keyof DatabaseWithoutInternals }
  ? (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
      DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])[TableName] extends {
      Row: infer R;
    }
    ? R
    : never
  : DefaultSchemaTableNameOrOptions extends keyof (DefaultSchema["Tables"] & DefaultSchema["Views"])
    ? (DefaultSchema["Tables"] & DefaultSchema["Views"])[DefaultSchemaTableNameOrOptions] extends {
        Row: infer R;
      }
      ? R
      : never
    : never;

export type TablesInsert<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals;
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends { schema: keyof DatabaseWithoutInternals }
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Insert: infer I;
    }
    ? I
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Insert: infer I;
      }
      ? I
      : never
    : never;

export type TablesUpdate<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals;
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends { schema: keyof DatabaseWithoutInternals }
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Update: infer U;
    }
    ? U
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Update: infer U;
      }
      ? U
      : never
    : never;

export type Enums<
  DefaultSchemaEnumNameOrOptions extends
    | keyof DefaultSchema["Enums"]
    | { schema: keyof DatabaseWithoutInternals },
  EnumName extends (DefaultSchemaEnumNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals;
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"]
    : never) = never,
> = DefaultSchemaEnumNameOrOptions extends { schema: keyof DatabaseWithoutInternals }
  ? DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"][EnumName]
  : DefaultSchemaEnumNameOrOptions extends keyof DefaultSchema["Enums"]
    ? DefaultSchema["Enums"][DefaultSchemaEnumNameOrOptions]
    : never;

export type CompositeTypes<
  PublicCompositeTypeNameOrOptions extends
    | keyof DefaultSchema["CompositeTypes"]
    | { schema: keyof DatabaseWithoutInternals },
  CompositeTypeName extends (PublicCompositeTypeNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals;
  }
    ? keyof DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"]
    : never) = never,
> = PublicCompositeTypeNameOrOptions extends { schema: keyof DatabaseWithoutInternals }
  ? DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"][CompositeTypeName]
  : PublicCompositeTypeNameOrOptions extends keyof DefaultSchema["CompositeTypes"]
    ? DefaultSchema["CompositeTypes"][PublicCompositeTypeNameOrOptions]
    : never;

export const Constants = {
  public: {
    Enums: {},
  },
} as const;
