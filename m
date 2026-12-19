Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722661;
	b=Hm63qtY4BANoXyr7BHCYDH6uy45NdELZ57SKo6reqls/r/A1mlkpC8aKVJkfi4mTQiKp
	 McxuvPvrlOlKvVTQtrIigJtXxRZfzs2TS4yMVGIXb93+u4HNo3FDkEHMEgDFJ4KBl/+Wg
	 VrrqT6rqPsvSVNUmGy6U5me1qUJ8ABuAFQfkQMD7RllzTsIfHmABS4qO1RaXaWFjZsQxI
	 0IYoFehxeR033FcNpcWtS6PGJ1V8IQ/HuP9qcVUUjtxUgxpd2K0J1TUwhBzp2BTB0g+y1
	 J25yDJx43Q1NlZoi31w4s4aG4eNsTbChV6mrcXbw8aMI+IyE5x/Fe6wdDJtr5VNPAHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722661;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QAPcdHq/06uQf5tqQjIk3D8tlbRJb2DWJVJJJ98RJXE=;
	b=SLb/tqCsznLZ8yKJdGdns/Z4eUjYB7puSjHjvNN6has3hgpcWMq0zAkEov2Lh7c0uYAp
	 Wt9PD8/SeJ+tRPa7TuRxMnc8nSzwMUagKMJ75zZ+T927lT86VkG3e6Ga31Int9x8qKt5v
	 zshi0OPGBx9YrF6LU1jobFgLGucW0ZjUf5JdtccetnYQg50EHirYJSgvlSNnoeerH5EDp
	 3od1fUM/XzZ7DYcgSpqSkIiz4mXQSXKqekDu0CMN6gbsAMuzJyJBKRXhLID5+XhVIVWJH
	 k7P/1x2ak+nSR1V+0GMhOG+5I/ATuvc+8pr7BLhqT+2/sjtte49vanSufCcA2yn6CdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lhp2AJ4h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9CB606A32F
	for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 23:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lhp2AJ4h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08E311F000D9;
	Sat, 19 Dec 2026 23:24:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797722661;
	bh=QAPcdHq/06uQf5tqQjIk3D8tlbRJb2DWJVJJJ98RJXE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lhp2AJ4h+2/MqMPxqpY8pvySaoS0Xmnq8Nlkg8xj6fzWtJ5vV4r7eFHNwrgDzfLfo
	 BGrgwJBsw4DT9f8sIBdwVa/8nT3iXAzxJILuYgfhQheR9XSEiRGztgld4NZpwwBpfB
	 p596kK0LYwqZKlMD7LJmyauW3jqyRZ+I/1A1fzGTfpcwOZ4dUFr+F5KukVev0DYlRR
	 xECBw0G4y8jQCyAK10AS58Pwb+VoAMRQuffdnbJ+la4xBrjzZwG6FMB0Wlb6NzTenV
	 aNXCDXdYtZAYjlFLD1xaedcirvH6u+StupktXB92H76qc/+NNYzDC1XtSUbawRJ/YA
	 AKxxaOORROCuw==
Message-ID: <sashiko-outbox-279933@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] KVM: nVMX: Check SS.DPL and the injected event
 on nested VM-Entry into HLT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amirmohammad Eftekhar" <amirmohammad.eftekhar@cispa.de>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261219231554.307810-2-amirmohammad.eftekhar@cispa.de>
References: <20261219231554.307810-1-amirmohammad.eftekhar@cispa.de>
 <20261219231554.307810-2-amirmohammad.eftekhar@cispa.de>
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
Date: Sat, 19 Dec 2026 23:24:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: nVMX: missing Fixes trailer for GUEST_ACTIVITY_HLT
  consistency checks
--

commit f12b841ffe0ad1284bebe01d371fe863f443d371
Author: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>

> KVM: nVMX: Check SS.DPL and the injected event on nested VM-Entry into HLT
>
> The SDM's checks on guest non-register state include two for the HLT
> activity state that KVM doesn't do:
>
>   "The activity-state field must not indicate the HLT state if the DPL
>    (bits 6:5) in the access-rights field for SS is not 0."
>
>   With a valid VM-entry interruption-information field, "HLT. The only
>   events allowed are ... external interrupt or non-maskable interrupt
>   (NMI) ... hardware exception and vector 1 (debug exception) or vector
>   18 (machine-check exception) ... other event and vector 0 (pending MTF
>   VM exit)."
>
> KVM accepts both.  With SS.DPL=3D3, L2 ends up in HLT at CPL3.  With e.g.
> an injected #UD, KVM skips the halt because an event is being injected,
> and delivers the #UD to an active L2.  Hardware fails both entries with
> "VM-entry failure due to invalid guest state".
>
> Do the checks only when a nested run is pending.  When userspace
> restores a vCPU that already went through the VM-Entry, vmcs12 holds the
> activity state the vCPU reached afterwards, while the valid bit of
> vm_entry_intr_info_field is only cleared on VM-Exit.  E.g. if L1 injects
> an exception into an active L2 that then executes HLT, which L1 doesn't
> intercept, KVM_GET_NESTED_STATE reports HLT together with the delivered
> exception, and rejecting that would break migration.  The EFER checks in
> nested_vmx_check_guest_state() are skipped in that case for the same
> reason.
>
> These go along with the checks added by "KVM: nVMX: Reject nested
> VM-entry in a non-active state blocked by STI/MOV-SS" and "KVM: nVMX:
> Reject nested VM-entry in wait-for-SIPI with a pending event injection".
>
> Signed-off-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>

[Severity: Low]
This fixes missing consistency checks for nested VM-Entry into the HLT
activity state.  Should this include:

  Fixes: 6dfacadd5858 ("KVM: nVMX: Add support for activity state HLT")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219231554.3078=
10-1-amirmohammad.eftekhar@cispa.de?part=3D1
