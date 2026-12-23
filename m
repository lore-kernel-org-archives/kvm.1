Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043123;
	b=OvJbAqHGYDX/hUWn8T3xbMJd9lyGAk2Vt35avq/bObiQj8Z8Pi0qK1sGquXxUcGg6FqL
	 c7bvwKimMc75ib05IZ5h6j6YAtX6x/RewyZqXlhdP4lDmBVAHea5JLFMujnyYKcNRrJm7
	 NqhepfNxZ350z7Amsb2UJ2cMvwaXacUQHuNec726jofl6J2skvhRoinjnd1JRQ6enen5t
	 bOJrHbuePueJEKGZ2zaLALw1G6ZW2X6OVfe2QWDt/tNIESHXsbh8e9NrymyCfQzV5aJi6
	 f7Wtvj3khXOexSmj58LWRDmiW/YdjpAZzo4z4TlMwtjS2bpIUKBXvBEJtOk8Uh0A32w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043123;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=KeOyKyEEi27JEn4CdA5XiIpWvcEJ+ITz4rhvi/imWYU=;
	b=CDT9vDQDrEMxWtIVwNPqM4FEAN1uCIC68QWh/4Wz1SRNBPbDL3pyJOfHhEDmlYa7lR0h
	 b4pt60rLP7S+g09mP23cIJ8ZxDjz2eKBG1FwZl2/JukAn8AbLTu/K7PhHqb3YHixftA9S
	 cave4T3ZkoGDZFtr8cvUtwz/VFlC2+NaxYWFAn6bhAuj3yT+WB1USxoRuFANyKYwXroFm
	 KB9VmnVfulFcWjZfM5sCvbloZcqQY+OOgfc+xTGntNK1ktt83p6f/hn0shP3zoG6k2rso
	 paRDGiE2uRae4Mmo4E1gTm4MXsRWf0632cAjx8urGGfyehyBXnRt3uNLuxJxZ1FeEkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WMZ6UjzW;
	arc=none smtp.remote-ip=91.218.175.40
Received: from mta0.migadu.com (out-40.mta0.migadu.com [91.218.175.40])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F94606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 16:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27F94606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WMZ6UjzW
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jGIXN37GJZaNRAzRQZkUBxY+E8hu99wTyrFNO0LnDKA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798043117; v=1; x=1798647917;
 b=WMZ6UjzWtdSW3bnj+aHbFFYkiqXNMVv3/Z3/8gZH2emPLX4gH5OfTkZoY5KtUw22C1Gz+wpi
 45cOrqzxOj5hrfx1tyVXOHBS1LQ97Hy2fRQa0hLU12FRstnrMnuoT8wTUZxlUFEWT8yO30L891a
 Ya01wxTpAjvgy75XBLJ3qVWY=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5a99ec3ae5585542;
	Wed, 23 Dec 2026 16:25:16 +0000
X-Mizu-Trace-ID: 5a99ec3ae5585542
X-Migadu-Flow: FLOW_OUT
Message-ID: <2eba3a8d-173e-4f5c-a13c-583726fcda71@linux.dev>
Date: Thu, 24 Dec 2026 00:25:07 +0800
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] KVM: arm64: vgic-v3: Check VCBPR in VMCR, not in the
 guest's operand
To: Marc Zyngier <maz@kernel.org>, Peng Hao <flyingpenghao@gmail.com>
Cc: oupton@kernel.org, fuad.tabba@linux.dev, kvm@vger.kernel.org,
 Sascha Bischoff <Sascha.Bischoff@arm.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Joey Gouly <joey.gouly@arm.com>,
 Steffen Eiden <seiden@linux.ibm.com>, kvmarm <kvmarm@lists.linux.dev>
References: <20261223051019.72591-1-flyingpeng@tencent.com>
 <86wlp02oi9.wl-maz@kernel.org>
Content-Language: en-US
From: Zenghui Yu <zenghui.yu@linux.dev>
In-Reply-To: <86wlp02oi9.wl-maz@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 8:02 PM, Marc Zyngier wrote:
> Please Cc the relevant people and mailing lists. get_maintainers will
> tell you that. Including the author of the problematic commit is also
> a rather good idea. I've fixed this for you now.
> 
> On Wed, 23 Dec 2026 05:10:19 +0000,
> Peng Hao <flyingpenghao@gmail.com> wrote:
> >
> > __vgic_v3_write_bpr1() is supposed to ignore the write when the guest has
> > ICC_CTLR_EL1.CBPR set, because BPR1 then aliases BPR0 and is read-only.
> > It tests ICH_VMCR_EL2_VCBPR in "val", the value the guest is writing to
> > ICC_BPR1_EL1, rather than in "vmcr", the live ICH_VMCR_EL2:
> >
> > 	u64 val = vcpu_get_reg(vcpu, rt);
> > 	...
> > 	if (FIELD_GET(ICH_VMCR_EL2_VCBPR, val))
> > 		return;
> >
> > ICC_BPR1_EL1 only defines bits [2:0], so bit 4 of the operand is RES0 and
> > the test is almost always false: the write is applied even when CBPR is
> > set.  A guest that does write bit 4 gets the opposite error, with the
> > write silently dropped while CBPR is clear.
> >
> > This went in with the conversion to the generated ICH_VMCR_EL2 layout,
> > which turned
> >
> > 	if (vmcr & ICH_VMCR_CBPR_MASK)
> >
> > into a FIELD_GET() on the wrong variable.  The sibling accessors were
> > converted correctly and show the intended split: __vgic_v3_get_bpr1()
> > reads VCBPR from vmcr, while __vgic_v3_write_ctlr() decodes the guest's
> > value with ICC_CTLR_EL1_CBPR_MASK.
> >
> > Only the guest's own virtual CPU interface is affected: while VCBPR is
> > set, __vgic_v3_get_bpr1() returns min(BPR0 + 1, 7) and never looks at
> > VBPR1, and the guest can reach any VBPR1 value anyway by clearing CBPR
> > first.  The 3-bit FIELD_MODIFY() keeps VBPR1 within 0..7 and
> > __vgic_v3_set_active_priority() normalizes against __vgic_v3_bpr_min(),
> > so the priority shifts and AP register index stay in range.
> 
> Please trim this. 90% of the above is totally irrelevant (and most
> probably not written by you), and can be adequately explained with:
> 
> <quote>
> 	4a03431b742b ("KVM: arm64: gic-v3: Switch vGIC-v3 to use
> 	generated ICH_VMCR_EL2") rewrote __vgic_v3_write_bpr1() and in
> 	the process introduced a bug by extracting the CPBR bit from
> 	the wrong variable. Just fix it.
> </quote>

+1

> >
> > Fixes: 4a03431b742b ("KVM: arm64: gic-v3: Switch vGIC-v3 to use generated ICH_VMCR_EL2")
> > Signed-off-by: Peng Hao <flyingpeng@tencent.com>
> 
> Cc: stable@vger.kernel.org
> 
> I also note that your sending email and the SoB tag are
> different. Please fix this.
> 
> > ---
> >  arch/arm64/kvm/hyp/vgic-v3-sr.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/arch/arm64/kvm/hyp/vgic-v3-sr.c b/arch/arm64/kvm/hyp/vgic-v3-sr.c
> > index 2dfb5ff9db57..227c078c2e99 100644
> > --- a/arch/arm64/kvm/hyp/vgic-v3-sr.c
> > +++ b/arch/arm64/kvm/hyp/vgic-v3-sr.c
> > @@ -903,7 +903,7 @@ static void __vgic_v3_write_bpr1(struct kvm_vcpu *vcpu, u32 vmcr, int rt)
> >  	u64 val = vcpu_get_reg(vcpu, rt);
> >  	u8 bpr_min = __vgic_v3_bpr_min();
> >  
> > -	if (FIELD_GET(ICH_VMCR_EL2_VCBPR, val))
> > +	if (FIELD_GET(ICH_VMCR_EL2_VCBPR, vmcr))
> >  		return;
> >  
> >  	/* Enforce BPR limiting */

Good catch.

Reviewed-by: Zenghui Yu <zenghui.yu@linux.dev>

Thanks,
Zenghui
