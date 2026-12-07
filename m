Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681860;
	b=bRqBeLRMSu68sANQTKpRIbZwpPRJwMEBP23puRZWPJakjFXBmCXdV0mzv+wZXT4IojLe
	 AKA6poDz7Mo0nHR7G1omiWWAYAZ/CrIOHoLDCzQeJITKhOGfXn0Vbq7WjB9rF/zUTfaZv
	 2rrAUO83AdB5WseiYPbFII9ndVzFNUDfd5tAqCscMilMx5engDBEfaUPhA+GjtwEcyQdJ
	 bze1k/OiQIufZUX/68C2lvyQNPVWc2AGbAIInIPWWO6OMsHLfsFc+naM+aH7vzGIRrhhJ
	 kEjErR2uRPr8zQCAxk13DWJsOcPwbV2DmgEMbWzL0/gQcFEv/mLhDE9asUU/MGwAFiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ydnP/Nn6tnRgqLbm6iGcLlFzglT4x8Kf13n2HFKuraI=;
	b=VgHuttB24DZMm36dN/xv46lvp1OudiXi5xQ/lQccJOF/6Kq6ipg0/h0i+1l01ID1VL49
	 0frwf/hlpEUUJHrcuOVJX6vcLBlQ/i4unu1mcJ/KIIk1W19mVtJYf5ZcUUzWLtkyaWDE4
	 8qBbF14HQzVb8fNmXlIwg97gaMqYUNxtck9KfFnK187FnDD1Gy0wIDl9JnKzfd525NTy9
	 wyQFpPYGZnxpNZofjj3P99O6tj9xpgOuCaCrH0KytqnnPWhiUEs/k10PzHYO+VII8PGyy
	 BhhM/7WtitTflXwPvJsccggA/EgXKLxGfWzkyawUwFkbMWB2hANxVJfIANHghFjV+uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cBh4CRzi;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7665D606A330
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7665D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cBh4CRzi
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so2573468a12.3
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681859; x=1797286659; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ydnP/Nn6tnRgqLbm6iGcLlFzglT4x8Kf13n2HFKuraI=;
        b=cBh4CRzibVoZ6+tf0a5AQYIzQM7pRA1/v6TxNv/dSU8q6yq7B8Aw1VohiGMDqLQLqS
         XssRdF9ssOa8xyq5Tq/CoG63PpM8AVclrWc7b2viguyZMfeHDv74W1BRvwn9ePeJQYXK
         EV0DROWFo7ZO6I8vPDgLptb7vi/89kDu3afhBJsPfRDikiCIaGn6BlZTQZQNx3CzZLRg
         CamL2q3PZ3/3WuC2IN1Y2O9LM7/6D3f6v3acf0DLE8u2Hr7BVjyuALUAjxEkkipwYGVl
         fQgrmRuZ4u45zhpCgBWilhiqgAFmjPJL2DGo/J84vBOWdgJ4ayFlhCZDcUTE/oituJJh
         t9GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681859; x=1797286659;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ydnP/Nn6tnRgqLbm6iGcLlFzglT4x8Kf13n2HFKuraI=;
        b=wY6nGMA/u2wfnIGGO+ec3axYkZxvE5KvK9qgQ20FGF4LO3Igq7XYHl+XE/BudDFP2K
         2VMlvtBks6CIHT7a2DZco/aD7z9FTIoHloTshq7JJZgw8TKIiO84Gok8isKC7/k7zUr7
         RUXK4SxpNlTAKck7deMrlD0vVspH9nciwAt0wDybZXUd35t1ile0LzfTTFmDbKoJrrsW
         HmFCm/vJKqFzaVZZ7df1cnNaCQWgnqCPPjIZv/c2iitICu9VADOR5+Fy8GXBnc/+B5xE
         h4g5TvyFq8CSF3bfZGjFXF0tLK5AoE00resn/uGYMRZ7yjgITni7Ry/ooqrFBPCA7/ki
         GZFA==
X-Forwarded-Encrypted: i=1; AL+hErF8oIFdsSeHNa3/KGkbLIw3D65sElFgTsAldaCsoUuREgqCjrtZPQ8rJW6hD+LOSuRFaJ8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8iFIK7g8IaupbsvALB52/D+s8NmHTEtfHJGhgCP4zqfLpcBSlc
	EZnbT8TQ9l168nNzHOl+LGuvPPUCiZKuu5zt6IKTgpy+B09vgN1o0UYEclh2OLbJT+oamYU/TVm
	651V2tw==
X-Received: from pgbm1-n2.prod.google.com ([2002:a05:6a02:6181:20b0:cc7:492f:3ac1])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:7010:b0:3f8:c7b1:6899
 with SMTP id adf61e73a8af0-41561f3275amr12088714637.42.1796681858627; Mon, 07
 Dec 2026 14:17:38 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:30 -0800
In-Reply-To: <20261013231728.883001-1-yosry@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261013231728.883001-1-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668078357.56766.7098331039871083118.b4-ty@b4>
Subject: Re: [PATCH 0/4] KVM: x86/mmu: Don't sync cached roots created for a
 different MMU context
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Yosry Ahmed <yosry@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Tue, 13 Oct 2026 23:17:24 +0000, Yosry Ahmed wrote:
> When invalidating an address, KVM walks and syncs cached roots using the
> current MMU context, but cached roots may have been created for a
> different context after a nested transition.  With TDP disabled, this
> lets a guest trigger a BUG_ON() and crash the host (see patch 3 for
> details).
> 
> Patch 1 downgrades the BUG_ON() to a WARN_ON_ONCE(), patch 2 is prep
> work, patch 3 is the fix, and patch 4 drops a TODO that isn't worth
> pursuing.
> 
> [...]

Applied to kvm-x86 mmu, with the tweaked comment in patch 1.  Thanks!

[1/4] KVM: x86/mmu: WARN, don't BUG, when walking a cached root with a PAE MMU
      https://github.com/kvm-x86/linux/commit/00f2a8e4738e
[2/4] KVM: x86/mmu: Drop for_each_shadow_entry_using_root()
      https://github.com/kvm-x86/linux/commit/99ac827037c3
[3/4] KVM: x86/mmu: Don't sync cached roots created for a different MMU context
      https://github.com/kvm-x86/linux/commit/2247795ea6ae
[4/4] KVM: nVMX: Drop the TODO to sync only the affected SPTEs for INVVPID
      https://github.com/kvm-x86/linux/commit/8f72243a291d

--
https://github.com/kvm-x86/linux/tree/next
