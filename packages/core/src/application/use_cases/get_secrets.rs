use crate::application::exceptions::base::Exception;
use crate::application::use_cases::use_case::UseCase;
use flows_database::Database;
use flows_database::entities::secret_entity::SecretEntity;
use flows_database::repositories::types::condition::Condition;
use flows_di::Injectable;
use std::sync::Arc;
use uuid::Uuid;

#[derive(Injectable)]
pub struct GetSecretsUseCase {
    database: Arc<Database>,
}
impl UseCase for GetSecretsUseCase {
    type Input = Uuid;
    type Output = Vec<SecretEntity>;
    async fn execute(&self, id: Uuid) -> Result<Self::Output, Exception> {
        let secrets = self.database.secrets.find(Condition::new().eq("vault_id", id)).await?;
        Ok(secrets)
    }
}
