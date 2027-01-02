Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798871502;
	b=T6y/FjscCzb4ikRHdOU6EBFmW6ScgqgwTLqdwMTkFV6ggQjXhT4cjAwKZNGGJnB0dfwb
	 EIwH8cUXtAWxOYE0xmFNGMW+pVJ0a61HupHeab4n5VpJJ3U6Ufz6dp7E44m7vBi3y6Ep7
	 NGOYcV5hJwMXRdtCf4FD8szsAQ8aZw7GGiVEWysYnJ56FDSJIR2SjQ8pgBsVz3VnXq73E
	 QRKBC3MLDR5+N2D2eZE2051xP9iYTWTr7ebcskTeJEbfOGrxFM1tXAbHJSDehFOpkHOm/
	 pRINO2mhG25wN6WX9SjD8YF7llj3jEh3j7KWVz9Sgy+Wrl0lMSPo5KW5Bl3IMDeFHPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798871502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DeJqV25DDy/+yJd/N2ivsL/EjItVZ6zSPTxtP7msWY8=;
	b=hrl3WcFuchUXdDEB4bh4maag+izPR1tZkUZDBGJfLgJ3aP/YkXSU7+lX7cuOwtEfM8AB
	 UVuOty7TwsgAAwbjmBB1Z92JOFJ9+rQsrKfkjeDmXnzhcmwP2i1DmPF0bvH7UyjVQPaRX
	 i2nTp/C3o5REmvHP8aOFnfiOwEpfeFV4EJG6x4kinKBrdtIKjBmlRrYpYxwxnYEXhRTLA
	 mvh+2iJ3CzdywymN2BoQVinEIj+LFdUqk/xcaHP7+TZyf1Ho7C0cRa7h9NT3+P+aZf498
	 aONp7/KF+fhNc/7XUC0JPMoNzNkjeAMMCt3qNE/36vP/le3BeGEQ6Q6N51at20gm1UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uqR/ljrB";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0054606A684
	for <kvm@vger.kernel.org>; Sat,  2 Jan 2027 06:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0054606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqR/ljrB
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so5489318f8f.1
        for <kvm@vger.kernel.org>; Fri, 01 Jan 2027 22:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798871500; x=1799476300; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DeJqV25DDy/+yJd/N2ivsL/EjItVZ6zSPTxtP7msWY8=;
        b=uqR/ljrBZcrse/rSvNZqpPNhORsNhFhGIRKJ5hJ/q7YcKzchvb1bcjV0rklat++sQ/
         5sPXyt6fUVYlw+mGslE93rSeDV7seYKO7Xfnrs8yzM93d9n54NMoKGYGxV1H+DpKtoKE
         EoDseJnfyP5naFgynd73N5KxAG/3Flm8JYS4414dfQCWHO3sbhsd59AndQZIGwMIbnO1
         UcyT5D8p5tItyQg1yaYWhyrIUGoPsy09BWnXLfu7GewfIadGZi84oud0wWdCxjhm3udI
         D6HdKnlEnt+QJIKzpiSPileLRn5wryjo7mARwwFxQRZnYVqskohfP8+jBdAiTfBwAiIa
         +P8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798871500; x=1799476300;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DeJqV25DDy/+yJd/N2ivsL/EjItVZ6zSPTxtP7msWY8=;
        b=Wl0kmMzMDANuPq6YY+SREU+tM/he5DMCTx+OH6UovA4GIsKPk15bEYKKyk0nbljMlT
         kMPLWDxTKE5RM19F8P8W7EoRrLlqj24+c2b5WMoxb6BZQABraeNBxTgkKUPpuA5jwj7r
         1gls4bV1cI8RYuzG2s8/hTeRZ2cmf4ps72Up4pi+16wPtLyGpERbpO6k4UUxEJA1/fjE
         8DjFzM73N0Xgqus1x9OX3YM6/kMXPyOAFNamqyoTOARhH89jW3cLRN7jfpUw+u3PTBJV
         U+//MAHKOM+8v7e9avpxAF5vU7cc3wywToxabSVzuvKrK5kDVcnQh8kdamIhX2jd69lX
         Lt/Q==
X-Forwarded-Encrypted: i=1; AL+hErFgekYiuXLcgOgnWkcPVCVMNKkvB2jr/VJ/c444g9e/hBQQy/9i5CYzpJ405p916MGvgNk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEClKZSWY2d9oeHsBUC2BhdqakwE4xFSArqI4Y8eEQ4vEMYUF1C
	RarEAISEDOr5KGETGNOMwt454lp9jb36PdOlekrPU5rsd0CEods0Bxna
X-Gm-Gg: AZFdTZdkvBuex/T3WWU8dx2qhO5utlNWOTdrp4SnMsbS++M6ybhdb03aFUoh6r56epg
	4Fada+nwuKxISbszQNCHx8CubyAyE8o4/KELd1p6ekEnU7qLisUFLlvTun3Yc/ZRI9HN4LeuEgV
	bb4gRwj0lCwpDD3HNJp3XzX3/y++C96VTPDPYpk8uyNk2Xa2VcQKCOChYbWFY7DpgbxgVnL6FMx
	5LoMXnI4HhLxtBsEdfQMs0GMDTI5d/T50SvjM2mdDk4002zhVxXeBX4d0bsFu6LpCIwY9IsofzC
	JLeQC8dyNV4zxbru5QHyWPz9Dmt7KJBnRWGR9Ol/fUow3sXStKh7vGl61/ikFWKID0/XC0REl2+
	2zD2Hr7IzJM3JNkQNnt9PNFeKl0IHVyJbTEwKG+OvLVyWGauUQszYs+n/Nj2n3jE0VN8lYDcTi4
	CSKpf9El49SbtOo3Oggdsz0aYHgQ+mglXJiKL3qOIRhokuxpm8dt3qkEY55DaHaD2uX7zlJgKa0
	x/9ivDoQt7CxATU3rxf5Bh0yjZ3m31+KUWpru9Shj5z7QFA5V+42ryonjeGzGcYkjgM76AmNQtz
	dsgW04UdLKgCEDU6qdipb0/zwGZc+FEbZn0hKLaZaMA4ekxrQIA/Xg0RRecXVhdK8wvp1TDlb9e
	g/1JKUU7GBDVwJA==
X-Received: by 2002:a5d:64c9:0:b0:4f0:42fa:8b5a with SMTP id ffacd0b85a97d-4f042fa8e31mr49081147f8f.3.1798871499844;
        Fri, 01 Jan 2027 22:31:39 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.16.242])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm68992526f8f.48.2027.01.01.22.31.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:31:38 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: sashiko-bot@kernel.org,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseebashraf091@gmail.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	D Scott Phillips <scott@os.amperecomputing.com>,
	Zaid Alali <zaidal@os.amperecomputing.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	haseeb.ashraf@siemens.com,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3 3/4] KVM: arm64: pkvm: Let the host emulate the vtimer registers
Date: Sat,  2 Jan 2027 11:31:28 +0500
Message-ID: <20270102063128.319905-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-292595@kernel.org>
References: <sashiko-outbox-292595@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

In the pKVM guest configuration HCR_EL2.TGE is 0, and then an EL0 access
that CNTKCTL_EL1.EL0VTEN denies traps to EL1, not to EL2, so the host is
never asked to emulate it. Arm ARM DDI 0487 N.a, CNTV_CTL_EL0 (D24.10.25),
MRS access, PDF page 11692: for an access from EL0 the EL0VTEN == '0'
check comes first and calls AArch64_SystemAccessTraptoEL1orEL2(0x18). That
helper takes the trap to EL1, or to EL2 only if HCR_EL2.TGE is 1
(page 16414), which is not the case for these guests. The
CNTHCTL_EL2.EL1TVT check is the following "elsif". CNTV_CVAL_EL0
(page 11696) and CNTV_TVAL_EL0 (page 11700) have the same order, and the
EL1TVT description says the trap to EL2 applies "unless they are trapped
by CNTKCTL_EL1.EL0VTEN" (D24.10.2, pages 11584 and 11592).

D1.4.5.6 (rule RZFGJP) is consistent: a configurable trap routed to EL1
(or to EL2 when HCR_EL2.TGE is 1) is priority 22 (page 7400), ahead of
a CNTHCTL_EL2 trap to EL2 at priority 26 (page 7401).
