Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681848;
	b=R5sH2/ykbOah4s9pmhtu2mNScyZP6SBBIp5mdVbpz1RxE6QQapIU+nhdsbuwtutdP3HE
	 fNv5HABnr2yGnfyujyccATFBG16fUOT3CWuS5HHwO0m4OfaOcS+ImoPWuKaZC+YKYlhiW
	 tgX8BSxfBQrNffLujNkLy8JKmiFrLrw+pBIUtprpgMbghAP96852Hs/enD/GPEtdyiNb3
	 1THuc1Fu1xy4cxdsEjudmaK1FODuTirLXGG59eViQY2S3qUFZ6LPYdkgOu+jeB3J6elNx
	 Naq5BTPerFZPH4sf+2sPgU8qGBaVUKEQ0iSMq2Nbw1NqsgRpEMJ7LF69NOJkuVjZ2WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=jW+ubkN3C5QU/6sflnZ++Ecsj2Amer/gXARVmmABMzo=;
	b=lYWa0l4CeXVd7iwsjbWbzj0cLdMmRBI6uonDHuZclKGOKTXXcfHVI2dwH2gYw7/A/PHb
	 gd2wMFxwaQ2i6zF2IKIinrcJ/SQC9lAlycPlylGwS3i+bXJPCUuugG+5k/D0zWwJ1vdEk
	 McKlK954MAPVXckb6/qfDoN+jOncGsV6xyJRiqdwhDkar5V9O3pD8nF4ja3GOLNp8DJxQ
	 rq/Q8jr6CwLzCf/LiK2TtpM3bzBZPFCNHoRd/qfJrKvqSlqsja4b0byAmGIjIWCEQI7O3
	 aFzZ9W9Vfmj9YDQxX1ah37pF4Snpo6Q8qKCAr1JoX8k387gLZawlwh8aoKhoNF9hw4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l1symCr8;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBE1606A32D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FBE1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l1symCr8
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1426c0ee8so53217955ad.2
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681848; x=1797286648; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jW+ubkN3C5QU/6sflnZ++Ecsj2Amer/gXARVmmABMzo=;
        b=l1symCr88oLR+MDzkQBO4bHggBZPjGGDrl70rGOZ05j0tf8O2OgiL9rOHpdhb0b0wF
         17Sq5y+19klOQd1dtlQqb2naws9brbg5xxpvPD8cEmnSV6Rv/EiZD3dy+YOQiQdmZQsP
         A4rMIfw+c8KYvL4KjPdvV6EXZs22oI1ahdEmUsRXyQxB+Hzlm7zitOFqGiz1SdTsFCVt
         m2yne8mnO0v+P0AIq41jFwRU4zma7zO3HdsckXmv4FUUykE/4UYeJO4EdZxGJPga0oQi
         W1xTTA38oIFp/brSKe/bQ+ZzsW1HE6aQYIiFlhgXOz387k1RYAYTiG4NmwwLSynizn1h
         3kHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681848; x=1797286648;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jW+ubkN3C5QU/6sflnZ++Ecsj2Amer/gXARVmmABMzo=;
        b=eL6W0y+z6r4E3kEPoNyGrz0d0CIkON525XcQDhdE/3+He4jupqeKRzkP9mMQi9izfG
         kZhZ9az5Hp802mdZaJh9bsfURjIYTDolmqgjqwm6PjB0kpmekPg5P+Xl8u4xC5Mo4q8w
         haBArHn30CTmzVmTNV/769qzf6XdddWkAgvydEJMUdv5OshxR++W4Vx9bk0GfdT30Bmy
         en5AwiOsgbV3Ff6SG8YzsjhVNkSDH/vIUW2ima0HI8ZJ0bUhp5qQxLlI1IoUxrQyqOtR
         oTI2bF/9dLlR2qEohFC2YvarU8cqYlRxMF3s8L1m+S5lDMaoAClupqSlpzqRMBkRDfJ8
         GkWg==
X-Gm-Message-State: AB4q+uHvaCL/ja/tzV4UiWeihqSb5mgjVVm9+KSgLg8cTKUefLsr6rZ0
	LtQrxfYat9r4NQn/2x9Y50zuWb++8LVp7UIhXtHY2WVMHXxUV+fd4JVt8n/QLBqf3SdQPuC0Rkj
	UtxqukA==
X-Received: from ploh16.prod.google.com ([2002:a17:902:f710:b0:2f1:176b:b7ae])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:908:b0:2e9:8505:5471
 with SMTP id d9443c01a7336-2f1b9eabbcbmr118856605ad.7.1796681847510; Mon, 07
 Dec 2026 14:17:27 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:26 -0800
In-Reply-To: <20261120-gmem-fix-gmem-max-mapping-level-v1-1-108788914fe8@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261120-gmem-fix-gmem-max-mapping-level-v1-1-108788914fe8@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668107032.57529.15363374752390283607.b4-ty@b4>
Subject: Re: [PATCH] KVM: x86/mmu: Prevent hugepage recovery on
 non-guest_memfd private GFNs
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Ackerley Tng <ackerleytng@google.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Fri, 20 Nov 2026 13:07:12 -0800, Ackerley Tng wrote:
> When determining the maximum mapping level outside of a page fault
> (such as when disabling dirty logging), KVM queries the VM memory
> attributes to determine whether a GFN is private. Userspace can mark a
> GFN as private in the VM attributes even when the covering memslot is
> not backed by guest_memfd.
> 
> Previously, this caused the mapping level calculation to fall into
> kvm_gmem_max_mapping_level(), triggering a kernel warning.
> 
> [...]

Applied to kvm-x86 mmu, with the WARN.  Thanks!

[1/1] KVM: x86/mmu: Prevent hugepage recovery on non-guest_memfd private GFNs
      https://github.com/kvm-x86/linux/commit/901d3dd2c4a4

--
https://github.com/kvm-x86/linux/tree/next
