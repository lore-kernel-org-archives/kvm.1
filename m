Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682606;
	b=wBsX0xrHmHLqqj65oYwLyfKFHsT9xuUUJmlTGRp8fYrDDSKdUf84GUp8jJ0+WglKWF1X
	 8jb55aU7FbYLi4QJOaqcX0li7ScWDZx8t6S5S0kMNNw/3PuTftTEPlxHTTKs04bfefcBv
	 6tgVkbeLUjeRwovMC+lvjqiaca1IuIWlpKssZ9DPO7vExfwNcDq94732IG72Mcvs9U+h5
	 IuCowhCGMJWtoOLdnsFDtn9ljjLonWCH600OPBdphWCtRV4BbMFqBi7frk23WdhObtmTM
	 Bhr8irmzw4vgJmLOrK/DuTZV6OWg2X1gLE1XFJ14zbcowIYNV8w9U4llsU530r9V9MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=feZSEEyIiEX96oNHharKBJtNQtwQKNCyHkzOQugaZUY=;
	b=d/Jac91ga2ShvBUP5nOmlcM8UuEP5xp/5OI6ue9v60umoCvYP5t3Hju7DOqi3jDE6x2f
	 JeeJ+/23SN6WsvshRfiiDHVcZ8EnuJZ9G/goMwAX/DluxOUtF/pPG3UxjxfwL9iIsj5yl
	 0D257vydr58rGUxeXIS5hE0hSQrmIPvXXX9yj3+9ZICdaPr2czWlqkoEypir6rP1Ak/CI
	 6cQj/3z6dM99ceKBn8T8HB23WQw4KfaPpGBDQz3RoNp48tgeyk/2nv+RIpn7kBMTE2loa
	 TCSb1JGQY4SfVjNmqSsBvGDq+cIplgUcadxGdWbtiK6BmWzH09AcoAJDgKzWvgUdz5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LFkOQQPu;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4267606A336
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4267606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LFkOQQPu
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f17b9759d2so50749915ad.3
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796682605; x=1797287405; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=feZSEEyIiEX96oNHharKBJtNQtwQKNCyHkzOQugaZUY=;
        b=LFkOQQPuyYY0B7cWZMS88BcEOn5/07DMqfn+3ylK4hpagg5AkkKw4W1DzOD/cSQItC
         DZQxpnhAL/1Jr2f9R8ilQc882phVF1Pfj3Jk1cJWHWyAybG3h7unnodQvKTAo5oAmZGF
         xNf8XQT8DNyLMMwCkrosPKm7q0bp3Jj/8rTkSsfKn4Cs55HYOjEEH3lQZTAbdjlwQXRO
         hJvv9fksSVJ0PLAH9HWovIGl/V1PndPnfUdLM038TLrlqFfo0MAPB+ZRn1/nIUmSmWfG
         3Uq6xShfBNBzcmWvhHDoLalIX5uVGW40Yes+R+vqvSGCZE+JkBGaOHskJneenJhkbz/a
         J6kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682605; x=1797287405;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=feZSEEyIiEX96oNHharKBJtNQtwQKNCyHkzOQugaZUY=;
        b=I1fDuS0vkOJ7HpGZ97fNjC25rdGpFIe+2aBj1F81/MmlChETEC6GLqXG8Fgb5DYqBm
         YEnNqX+U+siCobfgpPdUiltW3TL2Gnod37QW+HyU1QOr3Jy1geucx/HJiX3JzoLdHSw5
         GNoj0CztNpbfzKO/T9u9i2luXod53bNVoQYDtfdT7bAxLdtHWS1lugKpVJRMHEOO13s5
         wRXdzQOFW1HcUPhAxUUmqekuT3FzchB6yzcH1FOvgnOQm1tYnNyvSnYRnN87cvj5EVWV
         B2zy5GJXzjbDJmVMY88YzpQoQoDOQoJU1jxi1sQwnBaOX0pn8NgzvekqM5rZRpBmiCLf
         rfQA==
X-Forwarded-Encrypted: i=1; AL+hErHPUQBNtMLPYsTVxw1jJW5fGgW5gaFH8XASFGEXSZZmC7zOgH/zTDMB5oLO6uj36nuITAE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGLYxUnRoD2F74sCpTfbNkiTT4UAdS1J6TA13q8zwSZ353FlYB
	EUdshxsvOy5lzNGt018WLE9dnzQkGXyBp+OPKcO5UBh4W1H38sOebCkLiyDt0CAc471YTxvy9+J
	W7iCZkQ==
X-Received: from plbmg6.prod.google.com ([2002:a17:903:3486:b0:2ef:b30a:ec66])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:cec3:b0:2f0:4f8d:376d
 with SMTP id d9443c01a7336-2f1ba1a1a05mr125437165ad.37.1796682604894; Mon, 07
 Dec 2026 14:30:04 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:51 -0800
In-Reply-To: <75b8ccd5e278ce8f13bedeceb196f5b4ee9c5256.1794545500.git.priyankamani2100@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <75b8ccd5e278ce8f13bedeceb196f5b4ee9c5256.1794545500.git.priyankamani2100@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668147807.61209.5344294551037428460.b4-ty@b4>
Subject: Re: [PATCH v2] KVM: nSVM: Check full nested state size before writing
 to user buffer
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Priyanka Mani <priyankamani2100@gmail.com>
Cc: Dan Carpenter <dan@pereq.eu>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H . Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="utf-8"

On Fri, 13 Nov 2026 05:01:14 +0000, Priyanka Mani wrote:
> svm_get_nested_state() compares the userspace-provided buffer size against
> kvm_state.size before adding KVM_STATE_NESTED_SVM_VMCB_SIZE for a vCPU that
> is in guest mode.  When L2 is active and userspace passes a size that is
> large enough for the header but too small for the vmcb12 payload, KVM thus
> skips the early exit, copies out the header, clears and fills the full 4KiB
> vmcb12 area past the end of the buffer described by userspace, and only
> then does the caller notice that the returned size is larger than the
> provided one and fail with -E2BIG.
> 
> [...]

Applied to kvm-x86 svm, thanks!

[1/1] KVM: nSVM: Check full nested state size before writing to user buffer
      https://github.com/kvm-x86/linux/commit/fa8e374b8ee5

--
https://github.com/kvm-x86/linux/tree/next
