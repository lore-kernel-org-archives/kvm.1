Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182417;
	b=GUfZjxwBrD1pMvytNRujIjaoZNqwIKNoue7Yr4qNSZB/uK7HHmX6Us/GEWloU31rT0od
	 zzWPkE08euIerjwyGLglEPImPpQ0id82tXdbhVuS99Zjibpccx4kagaLkNzYuuvQPStap
	 LiG7Nc+KvF+DoJtYWzlkUcRzq8nU5Wpdhr8mhQKZetoaygfjoLx6F5G2ANUGTbknGN4Dw
	 Bb6w24kosT0NNPeBoE6QU36eUK0BJWaykSX0WFI7Xd0US9sjQTU2D0NiXO+SOpBH2y6PG
	 1lXgvKkzx8g56frIuve8/DGhD2G0ZPQDnlkl56GVClqpzRRsZAZR9eh7N0fvSaaPx8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oj8y1/HgL7K3riFveE7jP0ec09Mu9RPBVBa0SAwwWzQ=;
	b=3idFhjerB0FYKK9a1r/sap9uv90w36Vf/mvrc5U1u+OVaJ28S1OQ8aHXHCN0628Nhn49
	 rPwvQJHZ7Gj94bAGXfxfNZpYol5n1M+UXhCTguYKJpdpZXuuaq4sQ0Y3W6SDrh8QzunLs
	 uhG0qaoo2aYwgB+hk9eir3y2qjw7CGfYpWwD/245WUwGsjciNBR6GtVwgc1WNcrICcjiu
	 gfBjYtC6cbbRK/eieuq1qC7bzO/We0+2DLxN+OTR5TUdPVWKwt5rnhBuZiMnEORiQRtfY
	 teM246R+PmsfcANhgZnidenk39bO9Q73+mDOJfKrPoyUTyLXTPUG07RmLQCFF9VV6Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwp+8bZs;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93159606A31A
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 07:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93159606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwp+8bZs
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38431138772so4044391eec.1
        for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 23:06:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798182416; x=1798787216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oj8y1/HgL7K3riFveE7jP0ec09Mu9RPBVBa0SAwwWzQ=;
        b=wwp+8bZsDH8fGTzpHVelhYjRyMJoVFjoha9JHJdStOyZDyTG9BpMvspmlPcJKEDv4M
         CYHl20UrB2PyKygdxQf5tjN5GRCT6f+w14CEcams2FJsg8av8YcYrq0zUbEqxN9R82pr
         Hx9SznjOnBTKVVlRQkEuaZ4DMERoyffvhVSAWD7i407N4429pZNGw4j2xeKwkOMvfLAF
         CcGSsQ9k4I8LPd8oggNnfe5//O9UcPg5tP44zOld5ZrHoqeTLgoN38fH8L6nZrrdEgiP
         TxlJKURV6MrsVMqM3pWVEXV41I4hsvMbWIjslTsjnTmPI/MGuUXkPape7v/kEkcBUMms
         VIkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798182416; x=1798787216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oj8y1/HgL7K3riFveE7jP0ec09Mu9RPBVBa0SAwwWzQ=;
        b=FEfJB4VJojLXbGEuAt7ug/59raMK0xp7lvo8O1IQqA+GQBnow+lzl+6XNwHa5nymeR
         wvSIoNDXjcW9Y7K5r16LeTJvVu4+zm/6XmekZKLc2DIjvejos6s/Swy88li3P6gVhbjX
         z1sm3zL/3SecK9u+AE80hZG8DuR2yuW/JXagi+VpgPCHFTTa+tJieDOcWQtt3pzDkriG
         8FwrmvNs/XODjd49TXDWkIMIrRgmjF0+UiQGY693W13w3qEc4aQbkJ2ehVezcnCWCaA8
         akZfsDk6ZYpToxxI89aGqt7UoYQd+hTKmIPJkPcQjnWaUlQjUW2fkFI+OBCmoYLRsY+Q
         5R0w==
X-Forwarded-Encrypted: i=1; AL+hErEjhym3fIff9g3gHLUPHvmuQgjPjYRY/kfeNfY15bE1vghOi5KSjQhVlIMuv0tnzdiH32Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxdESsAyLrOofyoYlWFdwbn6e6GmEYq/0rlfQNmKvLU1Icjowo
	MgHL8qsiRHSP7uurBE66KXC/MDy0C290OGjW02xrnC6/qjI5GlkqXsaS
X-Gm-Gg: AZFdTZfzFlSLB9ITUk9KZqGpz9sneR3eWMuKReDTUuWitO1gb7FkEAgiGwm/0CFbkHv
	l8SN5S54v8gND4kRQw5zXYZ0tJywL7r3lq0aFFzbDjwBomS5uNF+SODL3DJR2+4mJLG5xEriiuF
	aDWg+r7Wkw4KoiJ2Q7ghCwZvxl5/3IrgXwPzoGmgFHFgN7QMUr2yhqI9b9RlHvPXzUXvX+aP2VH
	UllAbbe9oUhQAQBzTrOX/hQ8/Psl9KzpMY5DTvMTd0xO9GptqU7s6fEhu37g1TuFnFOyTwYi0CH
	mtE6pdrHTEGvDqlZdPaOz4x4uugpLxyTkebWFlp+uCy9Co3LLYW1iDe6MhD4TbylzO5E5oP+FMM
	FYeGA5WeFsEO2Um+fK9DObFgFFeDD7mAp8WOFUnf5iMd1EFoK3K9hxaHyQrHKu26hpEJF0RbB8E
	Svix8mzZDqrEH5GJTp5cT51o24DUJjFMTKz1KDr9IGplLkUCVa94KlELpCE6atOqPMCXtsOMBIB
	pFl6k9400bIYZmznuXdAyi2JTBnmP0mf38sRvzzecae4qidSjB0/Y789aM1Aks+aN7Z+3T3wisN
	vjGCTFGNvQ/0UnCQkVedVXUfaWAwTmaY5II+QrwrwPyTE0iqoWpMZbwlOYuTJlnU9Q==
X-Received: by 2002:a05:7300:7244:b0:389:9758:295f with SMTP id 5a478bee46e88-38b27967f12mr15312264eec.29.1798182415695;
        Thu, 24 Dec 2026 23:06:55 -0800 (PST)
Received: from localhost.localdomain ([156.239.40.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71369026eec.24.2026.12.24.23.06.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 23:06:55 -0800 (PST)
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
	pdaejun@gmail.com,
	zyr_ms@outlook.com
Subject: Re: [PATCH 1/3] KVM: Don't treat guest reads as writes in the async #PF worker
Date: Fri, 25 Dec 2026 15:06:42 +0800
Message-ID: <20261225070642.94687-1-dailin.guo.dev@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223-kvm-apf-read-faults-v1-1-6264215e2c1c@samsung.com>
References: <20261223-kvm-apf-read-faults-v1-1-6264215e2c1c@samsung.com>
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

Tested this patch (with patch 3) on Intel VMX in a nested L1 guest
(Intel Core i7-8550U host), based on kvm-x86/next (692aec42b449):

- Unpatched kernel with patch 3's test (kvm_intel.ept=1):
  x86/async_pf_access_test fails as expected ("Guest read was a write
  fault in the host").

- With the series applied:
  * kvm_intel.ept=1: x86/async_pf_access_test (10/10 PASS),
                     faultin_efault_test (5/5 PASS)
  * kvm_intel.ept=0: x86/async_pf_access_test (10/10 PASS),
                     faultin_efault_test (5/5 PASS)
  No warnings or errors observed in L1 dmesg.

Tested-by: Dailin Guo <dailin.guo.dev@gmail.com>
