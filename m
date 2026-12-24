Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109743;
	b=0MKay+F3/iYr/pWaK2kwqWPYIar1LR81/Yq8GnGEw5pAGjEO1+kidFwDl5tj0os7l21N
	 FLmmx55b5YqBKepeQ+h6jtoxucI9Szc4g7by/2GT9kLaV2/Z1bFyznr5rRwCxlJ7y1ImP
	 Y5t6lZth3a9v2oK7zLTzwIHHHVxpAlIqV4QQZfQ5Z6DyDkDBCsbROC/xWaPl7a61JlZ8e
	 eUoGhv17cVnOb/e+eQFx+p/ZWtwMvba6Vq2c8ZPFwVxUlZKBMLM/FwRvS4/Hq/Uu1SmjN
	 PuxixwTOHQ29CEeXftQTYI8x9ZsYGjwbwg3BJR9GNu+2zWdhcpxn+Y6a3LxeTdvSc0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109743;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NvbagmAcP+eZlBL5si2/AkUSktRLsoMkXdpa/q60KIs=;
	b=KnTnquIjML67NPT13Aqa6ab1DWXWLHFXVR6bRROh9BYHsjVNaUS6yg/9vKUiLUswLNsw
	 kB9D623MjKWRzdLBPjW3XOM3yvDjVMJyICLTWcTfftqMRoOX3i98fkMG7r5ffmI3awI/c
	 J7/LRBOqletvNFhBUCYe13djIhT3DBDP/t4MEYDVsVIK+RH3YFYY6+IS+L+L0wKJyRaOZ
	 PUPCCj56UUxeLPCJ+JM5LUWWg37RZjy23ZBGN9gBJ5Rtr11oq3wvIcKmsHiAGfy/0iuOI
	 RLSs/CBO1ZmGBrqZUXORfZl1y4He6L9IXU69y+pF4akwPVz3P6/5/z1IHBFcO1ZlQ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Afvv8Asd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F405606A31A
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 10:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Afvv8Asd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96F451F000D9;
	Thu, 24 Dec 2026 10:55:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109742;
	bh=NvbagmAcP+eZlBL5si2/AkUSktRLsoMkXdpa/q60KIs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Afvv8AsdSlu78SxqjqYlsidtdCYHKKyttb/LcaFT0ZPg226WK886KUY5Cq49TMl4h
	 qnvkxMFmLj2kOMnE5mDzBIKg61ye5s3k3JFJ/Bc6lFCUrfCgCr8vwpqLEGxrHkfB/F
	 KJec0X4IqMCRAxXwcv6PbIiqLdaoQnqf6iAee3ebgik/ZidCwheNWEHs+ntf510xh1
	 9A84whGiOwtgRSkzbFKlh7tIYJN+I2EUk4aSZ/2HSsr23b9aQnG9L1befJwBZqWf6w
	 1LSyn5iKEeXmdndXaqJ65sbR8iCp1Zx/U/WbjJN2zkaKPeB2zXTY5NIRP8uUe5Gf0L
	 Shks9FdoL74HA==
Message-ID: <sashiko-outbox-287211@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: x86: Don't write SynIC messages into SMRAM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyungjae Lee" <holyting07@gmail.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261224104541.2811846-1-holyting07@gmail.com>
References: <20261224104541.2811846-1-holyting07@gmail.com>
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
Date: Thu, 24 Dec 2026 10:55:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: x86: VM-wide last_used_slot contention in
  synic_deliver_msg()
--

commit 8d30636f04918a2f137154370bd0651c291bc922
Author: Kyungjae Lee <holyting07@gmail.com>

KVM: x86: Don't write SynIC messages into SMRAM

This commit changes synic_deliver_msg() to access the SynIC message page wi=
th
kvm_read_guest_page() and kvm_write_guest_page() instead of the vCPU-scoped
variants so messages go to the default address space rather than SMRAM when=
 a
timer expires in SMM.

> diff --git a/arch/x86/kvm/hyperv.c b/arch/x86/kvm/hyperv.c
> index eaa44b68dcc58..b4e7d497db32d 100644
> --- a/arch/x86/kvm/hyperv.c
> +++ b/arch/x86/kvm/hyperv.c

[ ... ]

> @@ -790,11 +790,15 @@ static int synic_deliver_msg(struct kvm_vcpu_hv_syn=
ic *synic, u32 sint,
>  	 * .msg_pending before checking .message_type.  However, this function
>  	 * is only called in vcpu context so the entire update is atomic from
>  	 * guest POV and thus the exact order here doesn't matter.
> +	 *
> +	 * The message page belongs to the OS.  Don't use the vCPU's current
> +	 * address space, the timer may expire while the vCPU is in SMM and
> +	 * the message must not end up in SMRAM.
>  	 */
> -	r =3D kvm_vcpu_read_guest_page(vcpu, msg_page_gfn, &hv_hdr.message_type,
> -				     msg_off + offsetof(struct hv_message,
> -							header.message_type),
> -				     sizeof(hv_hdr.message_type));
> +	r =3D kvm_read_guest_page(kvm, msg_page_gfn, &hv_hdr.message_type,
> +				msg_off + offsetof(struct hv_message,
> +						   header.message_type),
> +				sizeof(hv_hdr.message_type));
>  	if (r < 0)
>  		return r;
> =20
> @@ -805,20 +809,20 @@ static int synic_deliver_msg(struct kvm_vcpu_hv_syn=
ic *synic, u32 sint,
>  		hv_hdr.message_flags.asu8 =3D 0;
>  		hv_hdr.message_flags.msg_pending =3D 1;
> =20
> -		r =3D kvm_vcpu_write_guest_page(vcpu, msg_page_gfn,
> -					      &hv_hdr.message_flags,
> -					      msg_off +
> -					      offsetof(struct hv_message,
> -						       header.message_flags),
> -					      sizeof(hv_hdr.message_flags));
> +		r =3D kvm_write_guest_page(kvm, msg_page_gfn,
> +					 &hv_hdr.message_flags,
> +					 msg_off +
> +					 offsetof(struct hv_message,
> +						  header.message_flags),
> +					 sizeof(hv_hdr.message_flags));
>  		if (r < 0)
>  			return r;
>  		return -EAGAIN;
>  	}
> =20
> -	r =3D kvm_vcpu_write_guest_page(vcpu, msg_page_gfn, src_msg, msg_off,
> -				      sizeof(src_msg->header) +
> -				      src_msg->header.payload_size);
> +	r =3D kvm_write_guest_page(kvm, msg_page_gfn, src_msg, msg_off,
> +				 sizeof(src_msg->header) +
> +				 src_msg->header.payload_size);

[Severity: Medium]
Does switching to kvm_read_guest_page() and kvm_write_guest_page() introduce
VM-wide cacheline contention on slots->last_used_slot?

Previously, kvm_vcpu_{read,write}_guest_page() used kvm_vcpu_gfn_to_memslot=
(),
which caches in vcpu->last_used_slot and avoids mutating the VM-wide
slots->last_used_slot.  The VM-wide helpers call gfn_to_memslot() twice per
message, writing slots->last_used_slot on every miss.

In multi-vCPU guests using message-mode Hyper-V synthetic timers whose SynIC
message pages span multiple RAM memslots, this bounces the struct kvm_memsl=
ots
cacheline shared with slots->generation and slots->gfn_tree across CPUs,
degrading concurrent memslot lookups on all vCPUs.

Using a per-vCPU gfn_to_hva_cache (as record_steal_time() and
apf_put_user_notpresent() do), or looking up address space 0 via
search_memslots() without updating slots->last_used_slot, would avoid SMRAM
without causing this contention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224104541.2811=
846-1-holyting07@gmail.com?part=3D1
