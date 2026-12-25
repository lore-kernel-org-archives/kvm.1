Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182430;
	b=Y511kDPQLPUvhADzHpyzklUhtZuHfQhCrcIX1PI98bIebh/JEIqZ7WseBo99tDSohTc8
	 IMEEgJ5RqSTXc2ld0rICoAXU4oO4iwmzvtXJdFkPSClhNMe/OTYoNhIf0lFcchDJ0tqT6
	 BQ/pNBz9c/OgDSpI/OhKFDvNcRiKoTkcfXAxT5m+kELcGJf8yOaC2TiOxUl+VcbGBTlI5
	 h6H3XD6cYbY1br4JNPJLFnOiwt+83lYyh6/tzc5UEAdpxTYlNQ703GkTroqI1ghE1BHhT
	 /kR4Y9Cbu1A3I+VPHdyySZDkxIyKGQ+oP6yCrKdOgmG+vzd9nWVtV7WOx5t0Sond2/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lvj6wPqz7Z+nckFQOx7wKter19V0M+fDDqmYzJgpKKI=;
	b=rjvAypkwpWDknQ9BzzL0Q9hWcsfk/SPqtsWhARzXuiePXFadt/WQ5LDEAxNTmhVQjV5Z
	 QOMuYaxJ2EHhfsQ9E3LnuGlR/fcb1sr7HugVNcUJUEioXpyF+8FyYBz6hh1VBVeoStgbd
	 bd/EvGw5RakOAFKDwo7FGTF4synCMm8G58oCCg+7Fi4LZAMHcvtDj6cP51GasydPp2Pkv
	 ORf1MkYlhuRDR1mhnOCUfyNwVUXYOCq+CYqLdTRWdPFm/rTBDL6JMtQiBlpCzcEqG0G4O
	 yLX7OZmpIuMFj3Vgxm2y5iFPGxDXWcb9Ko2xHK5u8sLN8Pi+Jao5GXlXHXfjc5lFOjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEvVnlhA;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0F1606A320
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 07:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED0F1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEvVnlhA
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4870760eec.0
        for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 23:07:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798182429; x=1798787229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lvj6wPqz7Z+nckFQOx7wKter19V0M+fDDqmYzJgpKKI=;
        b=UEvVnlhAtS4ngggWqF/U3fP0NSZptgwOoun6q4B+8+uyVGXb5soKIj2qiEHbpnb6u6
         iNQTdXl5jGyHF3Qc5P0Yt9NxJrgA026yrqRXDI22Fzr/ugE0SoFkxiK6Xl+xpq3dZWEB
         0EHgJI+ZkXXr3GMgSDAgyc/OXxWJT+9FXfbjEmMdS5ao9IKwZnM6sDAWjbeo7gRRv+DS
         MBxfSRfjm+gcvRbAOn6YllqLC8frCQ8snZdocWLzgsx289in+n3VGNtrYmDDEPsebsax
         wz+6Fv5mmi7o5bU2CxPI19aIzQIlZ8Oa81+Xls7ja2rf9ujJOjtIhIBrEvgwn3neibIL
         FLwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798182429; x=1798787229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lvj6wPqz7Z+nckFQOx7wKter19V0M+fDDqmYzJgpKKI=;
        b=Xq+tNObg4vkQfj09sNGuXyF78kUUkzOuzXtusOdZAgpecSaOjl16lfrhlXJFn96AnT
         xKA11GidYnCfQOjZTBcQ6MszIA6rGuoy5qPTV3xxKpfnACjGPQuBwncE1tsCSyXWrNl3
         auNxDOSo9te4Yd92d5BH2jdiwQEE59w6llnf5OLIYCh8cMIo+Kwqr0IeOviZdXXqfs+0
         WPb4gQqX4VQOdML6Q/VAYJaHbZz8GYv+MG4kecAU5nQ7mM4Wd1e7t0GUgCqveH2j5JQ0
         TTZfaKZp0+gO+6N7Z7U4KXI4noOIZKMP1hmnoHnr2TLG2WAKUZxl4V3nGEA91+ErmHLm
         7UBQ==
X-Forwarded-Encrypted: i=1; AL+hErHvG6k7HxM0qS0cp2+w8FYGf95h/kcbqW2EiV3r4ky77ZU4W37rDU2fxVMMIbt8tvKNeb8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPWiMJiPdt8omA4ekVdRZ2VMkPqO8aqrTGvXpv15pslozwiRqk
	vdOyxyg6XCu4f4qodTj3zebYt6WNvsVp8hHxhOCrKCqqoI1LFyHY78kg
X-Gm-Gg: AZFdTZdWj2gFfmOcsCIiIunKT6W1BO4DGK5jHzU2t5k5jwLxEdHlUMwOsduiMsXprhl
	VWKu3JJjjh3vIMVWtgNmugixG9hrLhG5E0KjzxaYCTjZwspll8UzgjhKgyeg4x+NNND5RGLS0b3
	NGh9MGz/rYOzJ6D/XJMxzMQP6IbKPfbGbgaw6vKQl4RrkmwZxCsUAH/d7jbmEqqAXl6JvXepAJ+
	qxI3EUMf+XTm+Np5r5L8XtBI3JtU2KEklVyBcCtkguL4Aa0cbkJ/QJ12gtpj7yy92WTGHMfJD2m
	gRXitQHbeJxwS9PPXDxMeJIwI3aD6iFiuPOnRiWbe12esGavCyKzbT4kcybYJIbwj/Twa+Jj0W2
	t7Mpk/2eM4POq1Jj/sj1gCm4v7DMnAkKho1Yn3QN9RWjCgDQw592nxh6FQeE8v2hi8jYPTk58k2
	gzCIGEtVMebNQVwhjmKmgStRyKD1JsaRMut9k/Lbu/0qU25ImI61FUwAlP0EJLfAUVfhBMqFvNU
	NivS9pV9KsjZVenT++BfGpLWGSdAG5oDo8v4yS3y6N2k2WP0NteOa4wzaPmdFwSlcjnnKnLAhTp
	PgQSmqJ/ThjxrFHEN3QlytCP5apK1WfI4PUy3IFdQLrB+OwrBHqGHtHabE68xgAsSQ==
X-Received: by 2002:a05:7300:8c2c:b0:38a:44df:5d21 with SMTP id 5a478bee46e88-38b27905219mr15199449eec.25.1798182428938;
        Thu, 24 Dec 2026 23:07:08 -0800 (PST)
Received: from localhost.localdomain ([156.239.40.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm59770518eec.19.2026.12.24.23.07.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 23:07:08 -0800 (PST)
From: Dailin Guo <dailin.guo.dev@gmail.com>
To: Daejun Park <daejun7.park@samsung.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>,
	Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Andreas Grapentin <gra@linux.ibm.com>,
	Marc Zyngier <maz@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Shuah Khan <shuah@kernel.org>,
	Nina Schoetterl-Glausch <nsg@linux.ibm.com>,
	Douglas Freimuth <freimuth@linux.ibm.com>,
	Marcelo Tosatti <mtosatti@redhat.com>,
	Avi Kivity <avi@redhat.com>,
	Dominik Dingel <dingel@linux.vnet.ibm.com>,
	kvm@vger.kernel.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Vivek Goyal <vgoyal@redhat.com>,
	pdaejun@gmail.com
Subject: Re: [PATCH 3/3] KVM: selftests: Verify the access type of faults handled by async #PF
Date: Fri, 25 Dec 2026 15:06:56 +0800
Message-ID: <20261225070656.94723-1-dailin.guo.dev@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223-kvm-apf-read-faults-v1-3-6264215e2c1c@samsung.com>
References: <20261223-kvm-apf-read-faults-v1-3-6264215e2c1c@samsung.com>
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

Hi Daejun,

Verified x86/async_pf_access_test on Intel VMX in a nested L1 guest
(Intel Core i7-8550U host), based on kvm-x86/next (692aec42b449):

- Unpatched kernel with this test (kvm_intel.ept=1):
  fails as expected ("Guest read was a write fault in the host").
- With patch 1 applied:
  passes 10/10 runs with both kvm_intel.ept=1 and kvm_intel.ept=0.

Tested-by: Dailin Guo <dailin.guo.dev@gmail.com>
