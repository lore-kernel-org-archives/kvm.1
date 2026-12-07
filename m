Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682595;
	b=ZZE4xfaCDUUoTeR2AS1CVPhDAQHoUyJTwXoRIujbpJmabdHTMB10p31kKi4vaSBsoSnZ
	 wZ76IB2U6cgdu7ow/OkqruH8YTMYWSEwPSyZWCDaDhzPIWHRLn5lPgR6hoYlsq5Djv8/8
	 tIXgG34KWF5+6mLGLBm3oVT2al4ThERJGIlfJH3anRylB/Po+sAjOvH8Q4b4xELZSZYTq
	 jHnZhFTnkbqc+flU9rUNyG+7+6nivaaFB6Ij0nLN+AGmiIWBiHW8RUnL6raJ35yovxkis
	 XNLrvBhXgHNYpsGmk+s7RbyoJlQDs+ZNlmjD4t6MYWGD2m59URYJjJPzPoTc+T6JCiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=aYv7bQyG8ipBMXT/IwpmIe9zGR0ZyVf0Cg55uqoGSYo=;
	b=DoZJ4WpmsRf3Hkz29D1jcUJpz4+q3rKxcETEb8dmSpiV7EEfLctvQoXTMJwA5up2FJ0h
	 4FtezdRkr8PpfqstdMiHwcyl08bKMMrHtaWg0NNFk54ruUEdTqcYO8ZL05ixBOjXTGXbW
	 LZvbryMY5IL0MdFwuRm7owhMJlvj7hdW60/3rz5zpuU2gj7fZRAgAonHELqhzMkZQT+D7
	 SRu6MevwBLEDybxdSb4ApKFavb8lxclZZ7Yf2/Rtilegi2jtNIsnX8FaPYZ4XDizJeJGE
	 oOJprKPT89C0gEu7aG+Njq4SvUJmWI75SJgedZOc8o3Kp2czuaMCHn29kSMH4+1+pBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I803KfJs;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E2A606A339
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29E2A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I803KfJs
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4cc89e86e4dso4893318b6e.2
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:29:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796682594; x=1797287394; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aYv7bQyG8ipBMXT/IwpmIe9zGR0ZyVf0Cg55uqoGSYo=;
        b=I803KfJsjGBuGX7r6EjtWlWZ3Cbpvw4ECuxnmgADPSXtKUXHz1/b1M3mJBFSIwu+dU
         W8zce4Rd42qCzblJBOl2NrtclkTevNk4jagXcry5gtyAXwj1BCYgzgA3GrGMJXfo+UEB
         ZPgGiNISln9ZqZh9d2HkwS8s693J+5LaLcz/eyWpaFVO/RBdZynSNI+iuVHDrOayjr6E
         CTLelnaVxBC48tkibVWXxJyBdOFGzU95E2O0hEwNsx6KyIyDd/RbUDqADZ8BhshtA1f4
         2Nzw6f2vEsiZsQGbxbOsHfsQ/Qic0m+zhy99ckh94iTJqlNk13nCbkCABQVbmvuV8ijs
         GNuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682594; x=1797287394;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aYv7bQyG8ipBMXT/IwpmIe9zGR0ZyVf0Cg55uqoGSYo=;
        b=YA90thTNwyj040UqJtg2oI7qFRuY6/BylmonqfouWr7j/U8zMicNPfFG+QpBva2Z3a
         IP3e7d/dgTbDscdO9rRgWJLopkkvzUXSl+AGOe7D85Sgv43Lje3+J707Xc9f5GS6ndNZ
         GpfD/h1lMpZA0o/EoeFPuA4WKkZ6A3fvvXAU+7u4vnqpqmmn5oyTSfTiYTBV8qf9lNIg
         hHYGgWiM25gGh+RXEcpd9nBZb1yqG8Yc8x4FzZ1iLmOoquCYUZi8lkNUO/N0PETZkpRc
         vFQMfYl8OV0Eqhei59N1nl7By/czU20yNrZfEPHk9PoX+lsnw8mdSTFDmhSXsK2Ml82G
         80tw==
X-Forwarded-Encrypted: i=1; AL+hErFhdqVtCVB7ZjL9peUOBcbY639E2oewd+mCtmVPCVzrfe7Rrxez4HohjfSGCSGEigpUSBQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9a73QYmNigats8vMXHJuazPBYlFjqb05KNlhCeaAMF0OL7gQvo
	6P+1d2lb5g5OVl4D8oUbpJC5y+t/S1VvMNF5ZuT2QvhCydbGuWzib+miqNVmgPeObWk9cQLalAJ
	g1ocUkA==
X-Received: from iodw25.prod.google.com ([2002:a5d:8179:0:b0:9c7:67b2:21c8])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:150b:b0:4e7:dc61:f4fe
 with SMTP id 5614622812f47-57f208adb1bmr10332818b6e.55.1796682593937; Mon, 07
 Dec 2026 14:29:53 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:47 -0800
In-Reply-To: <20261112000841.3013324-1-jmattson@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261112000841.3013324-1-jmattson@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668145277.60882.9517347274722168350.b4-ty@b4>
Subject: Re: [PATCH v2] KVM: nSVM: Add missing CET VMRUN consistency checks
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>
Cc: Yosry Ahmed <yosry@kernel.org>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Wed, 11 Nov 2026 16:08:41 -0800, Jim Mattson wrote:
> Per the APM, "Canonicalization and Consistency Checks,"
> 
>   [t]he following conditions are considered illegal state combinations:
> 
>    - CR4.CET=1 when CR0.WP=0
>    - Any reserved bit set in S_CET
>    - CR4.CET=1 and U_CET.SS=1 when EFLAGS.VM=1
> 
> [...]

Applied to kvm-x86 svm, thanks!

[1/1] KVM: nSVM: Add missing CET VMRUN consistency checks
      https://github.com/kvm-x86/linux/commit/6ecee56fca10

--
https://github.com/kvm-x86/linux/tree/next
