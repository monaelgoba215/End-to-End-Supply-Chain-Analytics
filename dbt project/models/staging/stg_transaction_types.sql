select
    TRANSACTIONTYPEID as transaction_type_id,

    TRANSACTIONTYPENAME as transaction_type_name

from {{ source('raw_data', 'TRANSACTION_TYPES') }}