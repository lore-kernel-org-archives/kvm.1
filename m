Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796162024;
	b=wdSnlA5TF22fJCB9Jrp+wIoLiKjsFBAEZ+2DVemDKsadUFP+VMYpWiU9QAOtOMs3b65g
	 a5P4zlozFI490kQ/R1+9U921QmKQZR2yvSvI3Tt8OZUi3ZkQw8nmmmLGo73WU1GZ6Lmpd
	 g1YnXCKkH1NxFy+EV0jEP89oMz/2Jec7TICcRk+5yPInOnv6/Z7izz86JeRB5dvlOv11/
	 0GYW1/gYgV+9ILRRVgmmaUGxIkVzs0YWgK4zHU4tsC6Nd1xgtf50DSux9N6NLGC9LKrvl
	 NLDcaUTwylo4WlMOqqfddnYc6zWldDVjKQZU272s+cMJPxwaOCMXyHNJcNCvzO1BHNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=F3u0bXmWl892HXfvV9z9nnU8JLSbh8aLfil+CjUfXXo=;
	b=Hn6GriK3mrUc/EjPMuX62svpegbIDdJLygAOdbLXp99+iqli8Q0Jh6ISlU94gBxqRaQh
	 AasA/iz5tkciy6pwH4Rkq3au/CoNx6/2c8ux/TrrJPH09f3pUELBYI6LiICr+WLGk6smj
	 on9jpAkRvcfgjO65Vf+tq2EVeURu1uV9rpAEBBa/qvnpiM274+zGvRB0qPa2sVeji84oZ
	 KA2XEqmLXc9jRmQSdmCAllu9DfzsN6wgAqXF+ubZfTC4LiUvVB1oxb5fW/lBO6OoXpAnW
	 Vzr5HSDCW0qu51Xkkq83ALlISb+RvqcJTeRYgGvJ2W3aFvfWcC6BfpEMbTAiajtM+5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IhO+DEeo;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A540B606A322
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 21:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A540B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IhO+DEeo
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1426c0ee8so36796415ad.2
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 13:53:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796162023; x=1796766823; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F3u0bXmWl892HXfvV9z9nnU8JLSbh8aLfil+CjUfXXo=;
        b=IhO+DEeosX7d+cxFBfQBBiakZJ4xjV7qGFCqhvA14Fj5azru5t6T7ZF85+swyk0ANa
         pXMMGvFb0ZXjHIicUMYc4nauRT32lR65mallKLf8AlT7U1X3d4LlqxHm/v7O5YwFFmKW
         tQH2OEfMSZchAhBdQ2CbWEqvxZ+/vz8ZRerQnTcDWaA/vqCSyw4swWgQup8LNjxccCdb
         wRKV/yFuosjJvgBFto1EuBYcMxwmpm9KUGn7eMRnnzi/meYpCrJPkVyETnpychwvA2b7
         GtXMp7zF5jwq/SqwvBNkqJkl8jgPgRF6rNdE6k9v1B3cB81j2HBX6PqZg2wp42LQErmC
         /snA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162023; x=1796766823;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F3u0bXmWl892HXfvV9z9nnU8JLSbh8aLfil+CjUfXXo=;
        b=rGW0avFbM57oKc5F9jWL3T7yBVg6+cM9Ksm3r9LLMA4Ed5j0oEU10UrtlqgJrsZpxa
         4RO7aEk0CrUdgod8pXL6xufbAqWfRDM9AJgnPABnjbahCONlxGS2cOBLfpeHiL9CE4wh
         BwP//OItu2IRnqppESP2XspsWe7nlfSUODjSlMNeMG0BycjEZ8Z3aH/SSKJxdwYjoRPu
         qLXssXl13wYQr5kWBO4w3L8J9ENpSIx8G3rAMihQZtDll43k1UPUg7GyBwxs7VSus9GS
         lGJqXlkZcTNn40VNlX+P32QfFgCVbhfsCkBlmsipZ2bZT05Lx5/qjsXUQkQPcTtmyrmQ
         vO0Q==
X-Forwarded-Encrypted: i=1; AL+hErEoU+WIw6KPqjeVgfyr1HIzHCU6lUXLEk0v3VCgl2tharwIlpVHVM6emd+rGuqmaQuX4vA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pjDKlBI7FITR7aCg57g//tTRE87C+9bRTUC3CUbNykl/gSKlc
	xzDUW0Umc7E9qC9U8ivooFNhCRh0E3ng7O2THkSPm5PGQsW4Q9YaD+N0BAWngTwCfzZ5ZJntb7F
	Fc7tg4g==
X-Received: from plbms16.prod.google.com ([2002:a17:903:ad0:b0:2ef:f76f:c4])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:e80b:b0:2ed:2b2f:8632
 with SMTP id d9443c01a7336-2f03f11e582mr430457785ad.22.1796162022590; Tue, 01
 Dec 2026 13:53:42 -0800 (PST)
Date: Tue, 1 Dec 2026 13:53:41 -0800
In-Reply-To: <c0016f0b-0513-415c-9a49-a5bd8b04c618@intel.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261124200659.471685-1-sohil.mehta@intel.com>
 <8525439b-5b3e-4eed-a09f-f387d8377013@intel.com> <6F472667-8E3B-4CA7-BC38-27C55B8354AA@zytor.com>
 <1a3ebcfc-dbb0-48eb-9674-7c34e5fdcb2d@intel.com> <e618f284-c9ab-4655-a80c-0acc915dc275@intel.com>
 <af9593ed-7ff4-4194-80cf-278acc8d5093@intel.com> <c0016f0b-0513-415c-9a49-a5bd8b04c618@intel.com>
Message-ID: <aw9B5dbk-LiTawOe@seanjc-mac.roam.internal>
Subject: Re: [PATCH v2] x86/fred: Consolidate the FRED stack pointer assignments
From: Sean Christopherson <seanjc@google.com>
To: Sohil Mehta <sohil.mehta@intel.com>
Cc: Dave Hansen <dave.hansen@intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Borislav Petkov <bp@alien8.de>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, x86@kernel.org, 
	Xin Li <xin@zytor.com>, Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Binbin Wu <binbin.wu@linux.intel.com>, Tom Lendacky <thomas.lendacky@amd.com>, 
	"Chang S . Bae" <chang.seok.bae@intel.com>, Chao Gao <chao.gao@intel.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Mon, Nov 30, 2026, Sohil Mehta wrote:
> On 11/30/2026 3:48 PM, Dave Hansen wrote:
> > On 11/30/26 15:43, Sohil Mehta wrote:
> >> KVM doesn't write to the same MSR as the kernel. KVM reads the value and
> >> writes to the VMCS field HOST_IA32_FRED_RSP1.
> > 
> > This is all optimization, right? How about the series just does rdmsr()
> > for now. It's the smallest amount of code. Start there. Optimize later.
> 
> Yes, we could do the optimization later.
> 
> Sean's request originated here:
> https://lore.kernel.org/all/aahchI7oiFrjFAmb@google.com/
> 
> "The simplest approach would be to read the actual MSR.  _If_ using a
> per-CPU read provides meaningful performance benefits over RDMSR, ...
> then have the kernel provide a dedicated accessor."
> 
> So, I am assuming he is still okay with deferring the optimization.

Yes, absolutely.

> FWIW, I measured the cycle difference between the per-CPU read and the
> MSR read. It was ~6x more with the MSR read but with all the things
> happening during vCPU load 3 MSR reads shouldn't matter much.

It's not even vCPU load, it's specifically task migration (or technically if the
vCPU is run on a different task that was bound to a different pCPU).  That's why
I emphasized "if" in my response long ago: the odds of three RDMSRs being meaningful
is basically zero.
