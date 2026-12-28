Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500036;
	b=voElm631BcG8hvZQNyXjKGSScAwJQcnYVxdC2S8bs+QOSghUpNMZagXYe0vn2SIyZ6ys
	 YhQTGw6QfYsxFH5T0yhAgvAEZL8xC3GfDxvUYpwrN1+UBPYCjMRX8mJWtZLNrbwtPLjdW
	 qvXqlVL7VjTbUKURev7PGFOyJ+UEw+dcGjis10p5BbuvoImiHBtxyoiEnweG4hnbfR9a8
	 EBlPK4lryD2K9eWE1Fnvt6m7lS9OqkFrnSLMbSNPG2MBEK/Y5AHO9YZm85A2TUT1K0efS
	 rawRbaPIMu0jQU8gi78bSxFpOtWdCFOYOCfwOxFZ8zEZibZA4IOWir3tbCNGQ6nAFgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500036;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=isveg11es6keyajm+EkjGcchvbAKgS+ah+oImmXyb/A=;
	b=k1bkxFdb5a5MJm8EPRx450BayoXc6Lav0W1ktwZfGR80MyPRgh0sG730zZnGEPUw6NVX
	 pgQ+n79n02Dna8lZ3WB2vX2x4320inR7VtUO7VTnLSIMkzSDga1OV+kd3C73e4tK7uE7V
	 f9Tugg3wl4PYR5oWsL5C8HyvmmoT3Ypi9rfwfDMfs3N/LEwXtcTjX7vDJAOTa9TzCGrMi
	 AQ5CZHSxO/pQukMkFtWmTGj722C5YbFOUeyMHqAwklbWVbnP8e+cOdmrsld7kf52ApT09
	 +uXBc8VFuFxHxtazGcTANa/9RYWmlbfassUquu01UEqkRofCUlxX618U2XPkBIGnoVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=UauAZ2h1;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C757606A31F
	for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 23:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C757606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=UauAZ2h1
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 672EE497;
	Mon, 28 Dec 2026 15:20:31 -0800 (PST)
Received: from thinkpad-e142931.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0E7323F632;
	Mon, 28 Dec 2026 15:20:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798500034; bh=yC9CfAAh23elzCvbynqnowtdDcjl2S8Nm1+v3oH5YiQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=UauAZ2h1utHuU1YDRWgNWi/CArKz0WFrqndkDzknzAF7HKzGGo3JwSRsA+cZGsXKy
	 RfOAealpqF4RZJADisRRuLZHSbU7nGbNQTWWOYon7/ROJGNZaJZzp383rXHX0AZFGg
	 E6r3SsDBi1BOyV+MgLy14mHM2KfqBO0bv3TvmRFI=
Date: Mon, 28 Dec 2026 23:19:38 +0000
From: Wei-Lin Chang <weilin.chang@arm.com>
To: Marc Zyngier <maz@kernel.org>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org
Cc: Steffen Eiden <seiden@linux.ibm.com>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Oliver Upton <oupton@kernel.org>, 
	Zenghui Yu <yuzenghui@huawei.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Sascha Bischoff <sascha.bischoff@arm.com>, Jia He <justin.he@arm.com>
Subject: Re: [PATCH 1/8] KVM: arm64: Move timer PPI unmasking to GICv3 load
 on GICv5 hosts
Message-ID: <lrt2v23tr2xexbo2gwdie5pturoi3fols75diqbppom4wlypid@fqmg45esztqh>
References: <20261218145455.3631025-1-maz@kernel.org>
 <20261218145455.3631025-2-maz@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218145455.3631025-2-maz@kernel.org>

Hi Marc and Sascha,

On Fri, Dec 18, 2026 at 02:54:47PM +0000, Marc Zyngier wrote:
> From: Sascha Bischoff <sascha.bischoff@arm.com>
> 
> KVM masks host delivery of the timer PPIs when it loads a vCPU on a
> vGICv5 platform so that the timers can signal the guest directly using
> DVI. It unmasks the PPIs when putting the vCPU, which can take the IRQ
> descriptor lock while the scheduler holds the runqueue lock. Lockdep
> can combine this with the opposite dependency from a device IRQ's
> affinity notifier because the two descriptors share a lock class.
> 
> The guest's hardware timers are already disabled in timer_save_state()
> and the host uses a separate PPI for its timer. Therefore, we can
> leave the guest timer PPIs masked on vGICv5 put.
> 
> A GICv3 guest on the same host needs its timer PPIs enabled for host
> delivery, and thus we unmask them again when entering a vGICv3-based
> guest. The existing Active update leaves the Enable bit alone, so
> unmask each PPI after restoring its Active state on GICv3 vCPU load.
> This removes the timer descriptor lock acquisition from schedule-out.
> 
> Fixes: 9491c63b6cd7 ("KVM: arm64: gic-v5: Enlighten arch timer for GICv5")
> Reported-by: Jia He <justin.he@arm.com>
> Link: https://lore.kernel.org/all/AS2PR08MB97869EA200D80B59F3939235F75F2@AS2PR08MB9786.eurprd08.prod.outlook.com/
> Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
> Signed-off-by: Marc Zyngier <maz@kernel.org>
> ---
>  arch/arm64/kvm/arch_timer.c | 36 ++++++++++++++++++++++++------------
>  1 file changed, 24 insertions(+), 12 deletions(-)
> 
> diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
> index b2c5ba499aa5a..93111161b7d39 100644
> --- a/arch/arm64/kvm/arch_timer.c
> +++ b/arch/arm64/kvm/arch_timer.c
> @@ -948,12 +948,6 @@ void kvm_timer_vcpu_put(struct kvm_vcpu *vcpu)
>  
>  	if (kvm_vcpu_is_blocking(vcpu))
>  		kvm_timer_blocking(vcpu);
> -
> -	if (vgic_is_v5(vcpu->kvm)) {
> -		set_timer_irq_phys_active(map.direct_vtimer, false);
> -		if (map.direct_ptimer)
> -			set_timer_irq_phys_active(map.direct_ptimer, false);
> -	}
>  }
>  
>  void kvm_timer_sync_nested(struct kvm_vcpu *vcpu)
> @@ -1293,14 +1287,32 @@ static int timer_irq_set_vcpu_affinity(struct irq_data *d, void *vcpu)
>  static int timer_irq_set_irqchip_state(struct irq_data *d,
>  				       enum irqchip_irq_state which, bool val)
>  {
> -	bool passthrough = which != IRQCHIP_STATE_ACTIVE ||
> -		!irqd_is_forwarded_to_vcpu(d) ||
> -		(kvm_vgic_global_state.type == VGIC_V5 &&
> -		 vgic_is_v3(kvm_get_running_vcpu()->kvm));
> -
> -	if (passthrough)
> +	if (which != IRQCHIP_STATE_ACTIVE || !irqd_is_forwarded_to_vcpu(d))
>  		return irq_chip_set_parent_state(d, which, val);
>  
> +	if (kvm_vgic_global_state.type == VGIC_V5 &&
> +	    vgic_is_v3(kvm_get_running_vcpu()->kvm)) {
> +		int ret;
> +
> +		/*
> +		 * A GICv5 guest may have left the PPI disabled on
> +		 * this CPU. Set its Active bit to val before setting
> +		 * the enable bit (unmask) so the host can receive
> +		 * timer interrupts for the GICv3 guest.
> +		 */
> +		ret = irq_chip_set_parent_state(d, which, val);
> +		if (ret)
> +			return ret;
> +
> +		irq_chip_unmask_parent(d);
> +		return 0;
> +	}
> +
> +	/*
> +	 * Use the IRQ mask to emulate Active for the remaining
> +	 * forwarded timers. This also suppresses host delivery for
> +	 * timers using DVI on GICv5.
> +	 */
>  	if (val)
>  		irq_chip_mask_parent(d);
>  	else

As a person new to this part of the code, it took me a very long time
to understand this change. In particular I saw:

phys_active |= vgic_is_v5(vcpu->kvm);

And wondered why we would want to unconditionally set active when doing
vGICv5. Only to find out later it's for masking physical DVI'd PPI.

Like this comment describes, while it's the same piece of code, its
meaning changes base on the calling context (sw active state emulation
vs GICv5), and this patch is adding more complexity.

You already know all the above :), but IIUC the original idea of the
extra timer domain is to hide the active state emulation from other
parts of KVM, whereas disabling physical DVI'd PPIs before entering the
guest is what KVM explicity wants to do. So I'm wondering if this could
be a good opportunity to reconsider the original proposal ([1]) of
having a set_timer_irq_phys_masked(), and leave the extra timer domain
solely for sw active state emulation. If that's done this fix can become
very straightforward.

If you think this is worth doing, I'm happy to do the work.

(PS: besides the original enable/disable_percpu_irq() implementation, I
find implementing IRQCHIP_STATE_MASKED for
gicv5_ppi_irq_set_irqchip_state() and using that pretty clean too.)

Thanks,
Wei-Lin Chang

[1]: https://lore.kernel.org/all/20260317113949.2548118-30-sascha.bischoff@arm.com/

> -- 
> 2.47.3
> 
