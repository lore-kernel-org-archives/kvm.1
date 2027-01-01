Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798840599;
	b=M3/zUFz8bQUJUJd20wL8rPP8aBt4sRp7NOwnU2hBQPqfiExzlDmjXVqde7oYZ4F7Xg4L
	 728yI/YDHrhSvpvS5GFuT2KGaU4XEmirxbltPdAtnJ0kuhIFioc9Dj03itE2LzYRBqqqO
	 6V/S8sasIUCCu1zFMw89dhQyuhPYeOeskneocAIEPKBWI4Bq6hn3ZvrLTwmv8CQW5Xx2D
	 LRRxl+YoUtOYlxkg4MbasT442lxT9M2iN6NsZDrUGFgoIcSdhZgG4/ty2yvHHZ2l0LhV8
	 hFftPTWD9i3jbxZh5wOXvwAIYKb/fAH5KLoz8kiT0aiqK9Hvcq0K/KiiTeeWYnZj5ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798840599;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hoYKAxojTuirCqO/HmOqIc4F4e414jP1Y96xWVZeWdA=;
	b=tNIplz97Er7rSU4GObt9Ze6cxvHSHFpzpqFQ3Eva1DkXrDzKPMhaqPdQreoX0ZnvN2DU
	 sZKE+JtC9/klzRIl+D9UqsnCN6AFv5cdQNZy1YZlmbr95EeelkMXLW3OPHysRCa46PpoX
	 F+E4231K1ymWSonYTHpoj772IqVpm/YsMfXyfVtRpEwnBqjrP+qzEG7NYGEGDkwtospFs
	 mDzIWiduyIjpQA4xobryJJ/CPHWljHFv0ZoaoPzl1j5nNCVsiHZCqkCMlK4WCxVYj+Ns5
	 K0PSADpGHFUB88RA0TCHiws+79Nn5UbTomGzGyHOZ+t8G3YZP57JmSr4JEIgE4QRMlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqZyhL1B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B441F606A31F
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 21:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqZyhL1B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E5251F000CA;
	Fri,  1 Jan 2027 21:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798840599;
	bh=hoYKAxojTuirCqO/HmOqIc4F4e414jP1Y96xWVZeWdA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jqZyhL1BWIIHBoJ2oVHj1UrOg3dKsxilBZ4wxFpyrePCOO+mqsuO/5zNhHZ8ms/Ya
	 YT6b7RqH+MWG8Q20RLqLMllWbGU7S5Yc86nSLXlbAkPlj0cI8i0zZqdlOeoX+zEhWw
	 KgTJtqJzH9v7s+FOL1MPT9sSGkmnVl/Rd43oB97owqpRt+i4VvLPLSClBdSiIxZhK5
	 aRT7Vj9X5zwy5XQuxTdS0lq8d0Sjmh/q0YjcuVyQ78U0SSg/K1xUSCLcyHZJt3lgKw
	 WC2vrI58EJIdz2K4p89HBhb+gSTdnL0hzDWgWp4PW9PXND3L1km4hq/XA+HK6IiPTU
	 h6ME1N9Hc72dg==
Message-ID: <sashiko-outbox-295038@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] KVM: nVMX: Expose Pause-Loop Exiting to L1
 hypervisors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chenrui Zhang" <zzhou5797@gmail.com>, x86@kernel.org
Cc: kvm@vger.kernel.org
In-Reply-To: <20270101-s2-send-v1-1-2622d92a7641@gmail.com>
References: <20270101-s2-send-v1-0-2622d92a7641@gmail.com>
 <20270101-s2-send-v1-1-2622d92a7641@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 21:56:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: nVMX: omitting PLE_WINDOW from SHADOW_FIELD_RW forces
  VMWRITE slow path
--

commit 2e9dfbb3f49a560241020b3c941aaea2977570bf
Author: Chenrui Zhang <zzhou5797@gmail.com>

KVM: nVMX: Expose Pause-Loop Exiting to L1 hypervisors

This patch exposes SECONDARY_EXEC_PAUSE_LOOP_EXITING and the PLE_GAP and
PLE_WINDOW vmcs12 fields to L1 hypervisors when hardware PLE is supported,
and restricts L0's ple_window_dirty writeback in vmx_vcpu_run() to non-guest
mode.

> diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
> index d0e09d59c416f..9187f92a311a3 100644
> --- a/arch/x86/kvm/vmx/nested.c
> +++ b/arch/x86/kvm/vmx/nested.c

[ ... ]

> @@ -2473,6 +2474,11 @@ static void prepare_vmcs02_early(struct vcpu_vmx *=
vmx, struct loaded_vmcs *vmcs0
>  		/* VMCS shadowing for L2 is emulated for now */
>  		exec_control &=3D ~SECONDARY_EXEC_SHADOW_VMCS;
> =20
> +		if (exec_control & SECONDARY_EXEC_PAUSE_LOOP_EXITING) {
> +			vmcs_write32(PLE_GAP, vmcs12->ple_gap);
> +			vmcs_write32(PLE_WINDOW, vmcs12->ple_window);
> +		}

[Severity: Medium]
Should PLE_WINDOW also be added to SHADOW_FIELD_RW in
arch/x86/kvm/vmx/vmcs_shadow_fields.h?

When L1 KVM enables PLE for L2, grow_ple_window() and shrink_ple_window()
trigger VMWRITE(PLE_WINDOW) in vmx_vcpu_run().  Without PLE_WINDOW in
SHADOW_FIELD_RW, each write traps to handle_vmwrite() even with VMCS
shadowing enabled.

Each trapped write runs copy_vmcs02_to_vmcs12_rare() and sets
dirty_vmcs12 =3D true, forcing prepare_vmcs02_early_rare() and
prepare_vmcs02_rare() on the next L2 entry.

Since prepare_vmcs02_early() already syncs PLE_WINDOW unconditionally when
PLE is enabled and init_vmcs_shadow_fields() skips unsupported fields,
adding SHADOW_FIELD_RW(PLE_WINDOW, ple_window) avoids both the VMWRITE trap
and the dirty_vmcs12 slow path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-s2-send-v1=
-0-2622d92a7641@gmail.com?part=3D1
