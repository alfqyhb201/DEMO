<?php

namespace App\Filament\Resources\Shield\RoleResource\Pages;

use App\Filament\Resources\Shield\RoleResource;
use BezhanSalleh\FilamentShield\Resources\RoleResource\Pages\CreateRole as BaseCreateRole;
use Illuminate\Support\Arr;
use Illuminate\Support\Collection;

class CreateRole extends BaseCreateRole
{
    protected static string $resource = RoleResource::class;

    public $permissions_clients = [];
    public $permissions_agents = [];
    public $permissions_campaigns = [];
    public $permissions_tasks = [];
    public $permissions_field_reports = [];
    public $permissions_evaluations = [];
    public $permissions_widgets = [];
    public $permissions_map = [];
    public $permissions_system = [];
    public $custom_permissions = [];

    protected function mutateFormDataBeforeCreate(array $data): array
    {
        $this->permissions_clients = $data['permissions_clients'] ?? [];
        $this->permissions_agents = $data['permissions_agents'] ?? [];
        $this->permissions_campaigns = $data['permissions_campaigns'] ?? [];
        $this->permissions_tasks = $data['permissions_tasks'] ?? [];
        $this->permissions_field_reports = $data['permissions_field_reports'] ?? [];
        $this->permissions_evaluations = $data['permissions_evaluations'] ?? [];
        $this->permissions_widgets = $data['permissions_widgets'] ?? [];
        $this->permissions_map = $data['permissions_map'] ?? [];
        $this->permissions_system = $data['permissions_system'] ?? [];
        $this->custom_permissions = $data['custom_permissions'] ?? [];

        unset($data['permissions_clients']);
        unset($data['permissions_agents']);
        unset($data['permissions_campaigns']);
        unset($data['permissions_tasks']);
        unset($data['permissions_field_reports']);
        unset($data['permissions_evaluations']);
        unset($data['permissions_widgets']);
        unset($data['permissions_map']);
        unset($data['permissions_system']);
        unset($data['custom_permissions']);
        unset($data['select_all']);

        return $data;
    }

    protected function afterCreate(): void
    {
        $permissionModels = collect();
        $permissions = array_merge(
            $this->permissions_clients,
            $this->permissions_agents,
            $this->permissions_campaigns,
            $this->permissions_tasks,
            $this->permissions_field_reports,
            $this->permissions_evaluations,
            $this->permissions_widgets,
            $this->permissions_map,
            $this->permissions_system,
            $this->custom_permissions
        );

        $this->record->syncPermissions($permissions);
    }
}
