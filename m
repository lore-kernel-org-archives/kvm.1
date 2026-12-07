Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681881;
	b=x+3k9wDfmwdQ9VermaWnWK+TfWI6mbbWruFINVt0z/gr5aIDa1weo6Jnd28Sd6F3U7JM
	 DA3eyNAaRTT/Ma2RDWm87msbkFEMfnWjqbc3f0dXXhsRExd1NclYvVFy45mXrpFKBv2Hr
	 D4UC27A6nC1un04DEJYO+dgSEh6ALTQwk1P1z0lFcbhCaafZ6zU1Rt5ilR1neF+ql5l6N
	 PzlsTowhLkzKLxBP1cmvNwWX8Ho5ltcgf3EdonLRR2uTscWNdV4gD563QohABWPZM1HNd
	 YbWeOtLv1MKQEpsJQOAMNMIhKz/Xa1FUhAHcGQzAh5bcyZBdHk/NMg0USswuE406cbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fclN4+/opQXgGoBKW1WR76Ah7pDT8JO4YpaHQH2Eswk=;
	b=KV0hRxrh+RAKrkh8OR8BEClVV4X9Mg4q19cHYj3WVbdlGQWHZGLtRSDX9Te4K4Xp/CRq
	 YRcuKPxzFMX43aUXBECeM+WK6mWjG4IG+4Cen3aYZoVfcWhD86moaivlzhEIikEvn5H25
	 uOtL3vXoxa9AuQVhJHo0gQKa051LxtNaQ9N+U1By+WOf8nSyIO0et7Qrc/v078tYvhXbO
	 7KFQIKy2If3h+fZ79pHJceKoBPeRLgQQQ6keTYMM8yxjdjfsbymXkelPY2XIvVze/FNsK
	 7OKxhcwOuZBhAHbeJHxL8td15W5qvvlFoh41PsM0Vwmc6zaAD5A971yGI48hQzQii5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KNJk6meK;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D11606A334
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7D11606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KNJk6meK
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so130194b3a.3
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:18:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681880; x=1797286680; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fclN4+/opQXgGoBKW1WR76Ah7pDT8JO4YpaHQH2Eswk=;
        b=KNJk6meK6103dbq99noW7rX5MsDmRTwdFJY9gR4TUCX+pZAvJZq1oyV8VyotpBsyAQ
         E4SHEE6B9fGZRRmC8033WI/rmWwI1zVe/UjF+77Fgbq36PggJV94ribuPXdkH9yHYW3q
         tx5Gq2+67/ZBjOBHJKC7jI5ASDAw3IJIO0vbD3Clu0FoCNaWD4cHVXwfCvKyoryNLaPx
         0ohopawxlmb5OZcRbzmZYjGGVicOIR+LxTldKO+goj55vQrkV9Fw15MMhRNqIyLDMhxI
         Jhsp6jmLwRz5d/t8SfpJpFYSOjuOSnPB86SPtd3Q7umSCUG7M7o65zbeLCLJ8FH8CaUV
         O3Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681880; x=1797286680;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fclN4+/opQXgGoBKW1WR76Ah7pDT8JO4YpaHQH2Eswk=;
        b=Wr0Stq+iXJ1CKpBudYffLus2n0Qt0WhB+kEU33LE7ueBFN+HIBJEEXdkIj8CMeZDSg
         MAkDGmIiDydSy8hGVYYvgGQ2566n+IxMhRqrooyk4VeW5XLPwNwKbLDIZcIjzdWxnZI9
         xbbYpndg+vodIYr9Jv7bT/Rd/7Ih9ot83nc5veQ9w8e1c4a100JM/WdLFg/7mnZmyd+x
         4Yfyu9Stvz0Eg0HZFQyjJFl3RK/4WqPhR8mFXqOwy0uu+Kzll9Dq6lUOwxnIrG2Ub0VB
         TvKcSEFQDQcd5CEcXqzBbFdpKQ9VmDY/XMlE4gmJBDTUXsOzV7SRn1sWCvoaysmyXg8X
         wfdQ==
X-Forwarded-Encrypted: i=1; AL+hErGvLtw5XkhTYP9SDl4VAwmgvnsIzN99+qETf8YzCnGH0iAlo11DwInfqXQe5//YEyBshlQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Nu/LOiZgT8+R8hHACnCNs03RCx3IPThFDWeDOSS9QohPb+Lmz
	QMWJ0vkJ8HCVRyKlfWKGlibd1eDBvfXEPpaAURD8iRX8ODnLTk/qmP0Gy5PLf0eKC1fR4zavJq9
	lkD8wmw==
X-Received: from pfbit16.prod.google.com ([2002:a05:6a00:4590:b0:8dc:9e70:31e])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:1916:b0:8e0:71f4:6162
 with SMTP id d2e1a72fcca58-8e071f467d3mr6244436b3a.53.1796681880132; Mon, 07
 Dec 2026 14:18:00 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:34 -0800
In-Reply-To: <20261123003350.198278-1-javid.rzyv@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261123003350.198278-1-javid.rzyv@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668117722.58530.6488393707711423243.b4-ty@b4>
Subject: Re: [PATCH] KVM: selftests: Use __vmread() for the optional
 HOST_IA32_PERF_GLOBAL_CTRL field
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Javid Rzayev <javid.rzyv@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Mon, 23 Nov 2026 01:33:50 +0100, Javid Rzayev wrote:
> The HOST_IA32_PERF_GLOBAL_CTRL VMCS field exists only if the CPU supports
> the "load IA32_PERF_GLOBAL_CTRL" VM-exit control, which is not always the
> case.  E.g. when running on an Intel VM in Google Cloud with nested
> virtualization enabled and no vPMU, VMREAD of this field fails.
> 
> init_vmcs_guest_state() copies the field into GUEST_IA32_PERF_GLOBAL_CTRL.
> The write already uses __vmwrite() because the field is optional, but the
> read uses vmread(), which asserts on failure since commit 4e824a04d4fa
> ("KVM: selftests: Always assert that vmreadz() succeeds").  As a result,
> nested VMX tests (e.g. state_test, smm_test, nested_close_kvm_test) fail
> with:
> 
> [...]

Applied to kvm-x86 selftests, thanks!

[1/1] KVM: selftests: Use __vmread() for the optional HOST_IA32_PERF_GLOBAL_CTRL field
      https://github.com/kvm-x86/linux/commit/b4ba473adbc3

--
https://github.com/kvm-x86/linux/tree/next
