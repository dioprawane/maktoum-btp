<section class="border-y border-neutral-100 bg-white py-10">
	<div class="mx-auto max-w-7xl px-6">
		<p class="mb-8 text-center text-xs font-semibold uppercase tracking-[0.2em] text-neutral-400">
			Ils nous font confiance
		</p>
		<div class="flex flex-wrap items-center justify-center gap-x-12 gap-y-6">
			{#each partners as partner}
				<div class="flex items-center gap-2 text-neutral-400 transition-colors hover:text-neutral-600">
					<svg class="h-5 w-5" fill="currentColor" viewBox="0 0 20 20">
						<path d="M10.394 2.08a1 1 0 00-.788 0l-7 3a1 1 0 000 1.84L5.25 8.051a.999.999 0 01.356-.257l4-1.714a1 1 0 11.788 1.838l-2.727 1.17 1.94.831a1 1 0 00.787 0l7-3a1 1 0 000-1.838l-7-3zM3.31 9.397L5 10.12v4.102a8.969 8.969 0 00-1.05-.174 1 1 0 01-.89-.89 11.115 11.115 0 01.25-3.762zM9.3 16.573A9.026 9.026 0 007 14.935v-3.957l1.818.78a3 3 0 002.364 0l5.508-2.361a11.026 11.026 0 01.25 3.762 1 1 0 01-.89.89 8.968 8.968 0 00-5.35 2.524 1 1 0 01-1.4 0zM6 18a1 1 0 001-1v-2.065a8.935 8.935 0 00-2-.712V17a1 1 0 001 1z"/>
					</svg>
					<span class="text-sm font-semibold">{partner}</span>
				</div>
			{/each}
		</div>
	</div>
</section>

<script lang="ts">
	const partners = [
		'PromoImmo',
		'DakarBuild',
		'SenRésidence',
		'IndusTech',
		'Groupe Horizon'
	];
</script>
