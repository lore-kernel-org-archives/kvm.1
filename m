Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796277954;
	b=mV/RvwOKpo8nXwmDFM3T0TnCyGB0QUWT2dv0lMz2NBGrLCpXqQCaCq+BvzsqN3FhUwa0
	 QDM3HYL9uQ6UNSsZRGrhW1YkpBfCGv2XLKIpuLYUXPHYgQLSYRy/2mq40RvB0vrCBZocV
	 BnQX+ZVNfgvYV6IekUMVdaG1j0Eop0U18c4xtAVbHNV2bM2pJHk9i1jtfogJfzTOjIpqJ
	 QrN/A/ZfoBLK8HUNhedfI1wcxjjGm6DALmmQc9D/oOtk1A2XhxaB0Bq35jTJEyHTdczNH
	 czq1XBCRyP24hyabNYMxWmSibxwzpoqktOuu/Hsiu/hh9rdLlAZiG6fOFpF4pnlFsPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796277954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I9spDgEve2x5rP/EG0vnilQwRYBOFhECe3ymMgDubvE=;
	b=hMkegu6p6yOLBRi74cBvO9dRwvusVzaXFZBktDza66djSnFGgfgXnxGRn0+zd1bDOlMF
	 p68SixFZqpKoOy4V99y7gwj+kejaJamvi6M12/fm8IhLE6eGE1+q9b55lWGDwfXBpz4lo
	 qk9o5bsL3UjH9U+5tTEo3LirJBnqsMzOu/DYAAV4k7VY+QXg6IJmVN7vYK/L+NpxbZahF
	 +C+i/XP/+0bBjrJH4bT1A1/LlYPyxfUIZsCEhvqjA67uA4ZWk5AaAKaFHaatD5EBm+aAO
	 uMfbX+LOdbm4IVWNxIdwUfWafZRSOZNL7AzR8gbIqJGkhAmYg4QYbKEkZmw5pS097dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SF/FApa7";
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D982606A32C
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 06:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D982606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SF/FApa7
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-36a6ce64b95so4727227eec.1
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 22:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796277953; x=1796882753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I9spDgEve2x5rP/EG0vnilQwRYBOFhECe3ymMgDubvE=;
        b=SF/FApa73cuctte1jIwhRzU+1taHXpyhci8y9oKU35XQtlt4Y/CF2ycaezEHBaKKcQ
         p/zCxRt8HbEiPgHKYGLVK+v4pNTl31cfG1G81ZwMPxP7S6wZJaPch0F8omRIy0BtvDJE
         y3qt/iuJbHiefjNImtJKasLw6s+fAuVBRC52MiQxlt0i5rd5k/xrIfCxXkzq+xTODliz
         LVIJBbC8ycJDfKxTKndPdmxMltmIcBAJF7OfkOzPxrn2swRADIQSdpNn3jWbHhCOzwm9
         SD/zcg0KiKQ7wuAit50CUacjLvXKb1TjCFBbS+/9CDk4h4fjZG3nTnEbswBLXIkyoy7P
         w+zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796277953; x=1796882753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I9spDgEve2x5rP/EG0vnilQwRYBOFhECe3ymMgDubvE=;
        b=dhuwWCSzpy+U2YQdqFzcp2IUvIbb6+2ZBS35GBuSU7/rRfFFNE/9/Nd7I+u0BZGib0
         pEQzi/Rb0HSfFwIkQQUYQyR8BgwD+17HMfVIF2CqaG2sn3T+WaNsMoFo73eGJHN4PS88
         sviOrAmKDfzLIf4iX0hLWD+PnFo07ogwG7kC4vO7n2/P33pl0vNGtTdBKTPt8YS7f/60
         jQqGFAsR72/1VV04Fou4peWRLbG2xCVYkfhMm8GSnhf8pEfOaEsmUffvd6EsA6OnbDXs
         YQ5nanpzGpeBfDjJ7/rW7/dAP+m6gxeiax3XghBRW2VA/s/54QwUd6XOHE0qaxBKzQEd
         OFAw==
X-Forwarded-Encrypted: i=1; AL+hErEozEY0SLLbSqKyE78vGYiIVdMYMThOxcxzPPGWH7dszwt+qZdGOX/1sjjxS8sQps+0CQA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zmdUeHeE99dUmSAfQJtjfwO33nAK8ki/OgzFPZBnqQYx42CgL
	IDwaoMLYNy+qkvnLf8/WBfrzKS6aVjE+YQECfoPrJ+8w7xUP+9pbiECv
X-Gm-Gg: AZFdTZc+PHj4msfbeAAfP1zqsd0hGAVXgucfZeoyMj89bT33mVGBrpDQL8sGktFI8m1
	vUoh6vplo/jsgjPEw9MtI7EYOJvRcdj4iRPNvNbD18GV4ecmSEAMEsgipKrCi5FCApwVSo5RlWb
	1/M60Lcn9IhGd4XjNdf/UMcFvZlHwhE2zOU6WDju/xtD+b8f9WiV65F7gBalAy+0ec6SSYLf/PV
	OkU1d3D6z+u8ybWJuHgGZ1F966v677DXPhwp51TwQsOjvW6LspAgeO6HQHABkXD3Lespw8mJahf
	uPK+nZMuquXXeaQHgoDqMHvA2JcVH2zoQwh3MqK85cP6wckhl/9hKD7h4Vz8RWy+B6CLtI5KN6A
	Fjnw0mQKYqh0up4GMMsV+yRnKEMzBtOa36xhIhatsx5sVWlsVNnfiMlkUUPtxQNqFJeBKHe8oaa
	KrqFgjRDlOy87iBOCsNRZF5R44UiMpGiQnE18GHzg7h7kwn9KlcHqEh6zl+6WY7zSvkpLwAVAkJ
	+4vCgmd/d77EkkOwfrk+1QgZCqLQSoYzXVLR7IwMaVYa21p2bBFjDuGNKKK7vegBOEmPXwxJn9b
	XPaSwX1UmLA42bdbtBr47BJXkjyngt2tvLk+5TOHVh2WL9IYkjvM/n+S00B9m2prdLYWIwGS5Ko
	b0HE25kQ=
X-Received: by 2002:a05:701b:4516:10b0:1b1:251f:d732 with SMTP id a92af1059eb24-1b5568e1e20mr39853317c88.31.1796277953277;
        Wed, 02 Dec 2026 22:05:53 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c1142sm96061209c88.2.2026.12.02.22.05.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:05:52 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] KVM: nVMX: Check the event injected into the HLT state on nested VM-Enter
Date: Thu,  3 Dec 2026 06:05:49 +0000
Message-ID: <20261203060549.39268-1-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-247213@kernel.org>
References: <sashiko-outbox-247213@kernel.org>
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

Right. vm_entry_intr_info_field keeps its valid bit until the next
nested VM-Exit, so with this patch KVM_SET_NESTED_STATE rejects the
saved state of an L2 that executed HLT after L1 injected a #PF. v2 will
check the injected event only when a nested run is pending, as is done
for the guest's IA32_EFER.

Thanks,
Zihui
