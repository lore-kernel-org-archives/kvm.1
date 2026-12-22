Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945270;
	b=GtM93oi8n5DOMGUmIs244H4Qgy/sm67Kp2TWRurrHUvEjWfvvDp8ADV/q2zEpv5ZcxuA
	 A9YDWJTXax51SrNxd2lOAB9QPvgU8EXAfWJfCXH6i0dbG+tWk3OHq5M3Rn6xp7RSLdulq
	 DZkecuuergYoiNqEBzpuIgLOjTvI30w7QkGMC8RSr1WRstujw9q8O7jRaRaY8ldVmaHjH
	 tDzZvZ+Fu88HK+eI0+42AtYQKW2D9hwSEBLfqyeGbQehMpTOqgJl3s2wLYxcMkvuAyoO4
	 UPxS3zp9IFgvOHxIhP/eap/pqGicJCUEzA4eJoRka2jNhcptixPpOFIdiHl5R8Ti4MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=YrfvBXx9luQuGiyNHWiiYqez+PSeiA1NUr7eJgwrjM4=;
	b=QkaQcb3SGhRWm+3+VqjEA26H+pXwvkccIiNA0o1jGrRRzmfn0hfvzbA4Vu9l5A+zDEpb
	 nmbaquhUpJcLBFocnvJ78GyqHycWlPx3iqlVtHJsAJsGtL9SK7p6alH/C9RmyNZi9L1P0
	 Y5SnHgt1Wf1mP9ubgfABP0biMKBfkQSXZWIN/fGiFyRv6PfjIaYg9IV6O0a33o3OXXM/F
	 lAlqTBq1cFcF8TfrsYVqiGnrcetrFCqSU1mq2XcTHVz4H9p6UHp2AlkIwh9npdPQgDOH0
	 e7lDCnScgi+Sb0g8p5RSJ5NPBpH2VOaJf5VQpiJ0Zt7b63ZrFGPuIaM1Cp4BTkD237w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5XwYleT;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE15606A334
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 13:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACE15606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5XwYleT
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso527476b3a.0
        for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 05:14:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945269; x=1798550069; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YrfvBXx9luQuGiyNHWiiYqez+PSeiA1NUr7eJgwrjM4=;
        b=W5XwYleThHVNUWoUJlfw4v9o4QryJgH3fL0eb9siPkGH/I6gnT6J1/8HcaSRCe4fxf
         5UcVsLH3V5CHkm3Y+/HJPDwxhsIw8RCjhIyVZeiMUR2wvnUzRgdW6FQU7LsbMbU/Z5vY
         zQcCg6v43uFoVEH/cQwxkn+EgRJGRp6sf0DW4bJjopJx4p8t7gJ0CHyMAEYigW/RyD2t
         0mcSVs1trGqxxdQr2Fsws8pmnbsLn+Vhn9VnvD2yRBoO3NHLeefBQTJ0R1HBRAaTGqqU
         G3yrHKrGv89T5vN6y2RDpDRPwYJvKzHmuPJrqexqWBelR85+QtWPCJqoBEWSeLYSB8K4
         iP6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945269; x=1798550069;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YrfvBXx9luQuGiyNHWiiYqez+PSeiA1NUr7eJgwrjM4=;
        b=N5GgqgqP8eL2kbPoGVsBGmvK1FVnJWPao1a6FWuxchZG6mBla3GhAoBTGtERdeqXQL
         cx8BCL4/Zkw1pSeRLnoPbM3PFQHM9eB7s52X9zGMCxZ8Y5hOv6jN0XoHoYoT99SWs9Fr
         QBcUccS+kJ37kB95um0rStw8ol6hERFaK3pG6P4uGAP2WueY2R3yRjv+NXdznBB7VJzz
         B9oeTBYPhNfDhawheL40P/vLNXFBAyOqhxE9vE8EHmkXug3svyyqwf8698hpOcB90buA
         75bmRhHWG4ITanaNVuDPYnih4724Dv1fctV6BE+GXXkfw77fAvoGmhDrHpvGJP1HIU33
         4o9Q==
X-Forwarded-Encrypted: i=1; AL+hErEfyMH0lqSOEpXb4qX4E8AQ9qqudwEbts12YnuhQyrESPYOaAtvM5ZuMP1ZG0eLGnia4tQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjN5Aq7wGIjErtzm9vqYbSZsD43746D6+a2O00eaW/rrOTVlbn
	sAHU6KwABZzfSaoxSp8eG0jJ/vAcpYNqsTbZEEZDF+4nIlezBKqBVAcW
X-Gm-Gg: AZFdTZdEPHhfO39hRPT17YvmoyT2LPSmIzbGICneewLr5Q+a+j5rxQtp59G+p3j6gF3
	Rqsc73SYFf9Fqn0/T49Gvt5Kj2lGU2jhssh8zAPT+qbR9RUqthbWMrYKNa5/d+siTxZeZaz06rM
	gHZSYVrexUj7ckLfX9qEAcAeT2IAsIS4vO4iO9/Zif9ZjRoU1CbTMGtey7fSIVfaTFQDL4PiUVp
	6WEC82+/1T3jySVuYqyQ7ZH++VUA/ESFkJD9TwWGU87Fs30FuNu9yIarzRc2gajQDcV3ow7Qyku
	3Z+WF2rU5rs6fXlSiHwoOTxsKfutQEg3JzKaj2EtNhIf8snq64Zj+E5OS12UK8XPEwGAQOWF3G/
	1Gv8Jww7AbDsugQf8JlIidB1bPp66debsJOrfsytkusuW6swnI3VmfAPA88SMyNB0TBEFIblXaI
	eICcQ6Ym3hZw/H4Wa67msOI2crLzTSPrgWZoEBoPUUTKkLxu5uvKU5uCTCgQ+mOl+GWkg3Kjvel
	oF9h/mejVbfEprnY2f2z9ZHUxLDgb4BGSQ+ReKAhouuVpXyBZz/oTgetFaFOEV0ZeO7P/WHohyZ
	f8k+QzOGUhJjGLt6jINNHeFrc5QBOwmXH6x0gzNdvldUH729WujYgBz03lL6xWBjiA==
X-Received: by 2002:a17:90b:1a8b:b0:3b3:ab75:c940 with SMTP id 98e67ed59e1d1-3bbbb44f27emr2018216a91.18.1797945268895;
        Tue, 22 Dec 2026 05:14:28 -0800 (PST)
Received: from sregs-v2-outgoing.eml ([211.178.18.119])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm10847309a91.5.2026.12.22.05.14.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:14:28 -0800 (PST)
Date: Tue, 22 Dec 2026 22:13:28 +0900
Message-ID: <179794520856.3191.6530886464594825187@gmail.com>
From: UYeol Jo <jouyeol8739@gmail.com>
To: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
Cc: seanjc@google.com, pbonzini@redhat.com, kvm@vger.kernel.org,
 linux-kernel@vger.kernel.org, tglx@kernel.org, mingo@redhat.com, bp@alien8.de,
 dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, amirmohammadeftekhar@gmail.com
Subject: Re: [PATCH v2 2/2] KVM: selftests: Test the sregs round trip with
 CS.L=1 outside long mode
In-Reply-To: <20261219231613.308122-3-amirmohammad.eftekhar@cispa.de>
References: <20261219231613.308122-1-amirmohammad.eftekhar@cispa.de>
 <20261219231613.308122-3-amirmohammad.eftekhar@cispa.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

>  - nested SVM: L1 runs a 32-bit protected-mode L2 whose CS has L=1;

I noticed that l1_svm_code() sets CS.L but leaves CS.D clear. With
EFER.LMA clear, that gives L2 16-bit default operand and address sizes.
The in al, imm8 probe seems to work either way.

Is there a specific reason to call out "32-bit" here, or would
"protected mode outside long mode" be more precise?
