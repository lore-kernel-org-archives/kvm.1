Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728227;
	b=aHCox6bspKIz8OTIjStXoAQ4X9sIdcIEBmEZl+nZ2+L7j5klHE8lUxZalps9X5hRz+LQ
	 jKRfBt+F5lqAfs30RAb17QQqWRCJihbrzFmsc2zG0DaebWgKQoskXSPlGsBfkJcKisLuc
	 XwBeArl88z5AhqzczrukRuD3WdimZbqaXFadGRjWlqI4YHfxP8Dk5m5WFCUCCP3209+Ce
	 epdv2Ll0XRTK3NSKB1780R3VzfMBVgq7XvXKSXuvyi4sBAFvB2mo2x+D/BLgFgB+AdFjw
	 FRnIOTNR2vS0i8T6JEssPFVu1LtHbK90YZk3MBUVcSZfA0W0fbGxnGoU5wToKpswEhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aNbtNNqfVqeyDe1h3wWk8Nfd8nmyi40BnxVu9QZk0rM=;
	b=VULPUe4kEe2VjayI74uUqcWh1bXqZd37r28ip+FghWO0IeY1FoFFGwaI+I/eyPsw3B62
	 Xl2rwImgEaZBuPwCuYWNwosUthwgGV8dPJ6qKTrbvfoSBmgOocA2gwLIciwAm6R5jKj8r
	 rkFdvKhO2DKAQyiPoiZVQEcCycY6rUJ138KM6d0+UNoHch/pJEgoYg97Yr7fqr0zQJrvO
	 oPPlKR1+J6emvVU0xgm9+veiHxUrjzFTkYMWUw2QgRMA5z8r9Qo60emWs2ntlP5dEJDb6
	 kjCr9oNaA5TomRZpl3I0L5ujVx4IeEN9Q46+Z25WI4KsuVjQeCI++BaSctn90II2OzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaSDQ66X;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D374A606A685
	for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 14:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D374A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaSDQ66X
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f2468a852dso3520731b3a.3
        for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 06:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728226; x=1799333026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aNbtNNqfVqeyDe1h3wWk8Nfd8nmyi40BnxVu9QZk0rM=;
        b=XaSDQ66XthZKUQs9+cVX19h1aZHOnvbDB4n3uElyBbGyrrmNJAFyNv+4jBY6GvsMA7
         mgL9Ez+oAea8fdzrIMxuzpBZK2BGNI7pLmvAZVRWIjWP38q06+vIFMlsuXwRzqc7or9m
         tbyjgXjYedJ56k0ZF9UDWT+IvnVgr9dGWHuJxIvXkj09ywOVRDPP8cl9PiPyEQyF/5pu
         vppf2PcLuFhOR2AiHeR3ErK7DWCbVNpBxPhGjsIwg58RZAivPdpw1UzBBL6xA3M0IS2Y
         ETkHKc+b9bf/7HlGSafw11uU1c2M8jA9iSjhyR6SJKEUtzPb+VgUqkgv6X5vd4Uqu5DC
         +NFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728226; x=1799333026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aNbtNNqfVqeyDe1h3wWk8Nfd8nmyi40BnxVu9QZk0rM=;
        b=zS5wjLbFA4UtJylOqzDcrxlDYFs/rnSkxZrMxtrsUtGMz/3KP66/iiafc+f2kY83rN
         3gFY1/LErKufMDmcWOxzp66WskJ883RRqq2Jemu8LrWFFywrCMoiPM5vkyiOony7t8yz
         43LgjhXvAhvSE1YWaTQRQ/TOoZ5I9H5dqJzT9Hzo22H4W7NzhOwNre39tbK234JsX5T3
         yvlGHzROFe7OX7wCFE6FJfrdXlIY7z4QADszUQk1+kxaUbSksPRqgtvgCcHsVHFb0ppV
         9+Mnjl5g2wsP+pVG203mqN2+GcOpAQk68UMDwuzxsdTexpb4mgnvICD+xkBJHdzZ3VyG
         zZCg==
X-Forwarded-Encrypted: i=1; AL+hErGlELBJ99jXrOIBTAtITBOl1IOUK61ZVoMUgMgfiVl8DhTbbrl4UX9D2JvpHQknuLU4VYk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5CW1fNV+cDtuVpMDMP85hEOrH/CczkL7H/YZNXuAA/FoZd02G
	g0ISiYOQhJ72+wVbAfisCkKNLy7uuzpkEnj9+yEPUf8GM+P4q04zwb8l
X-Gm-Gg: AZFdTZeoTfGhkpushAOtWaWcEMtGZS/9nfuTv+v9OuBuXeI7VIYppwYpG4HbqqQeMJ/
	evS9Up3V6iIXptAUBz7uLNw6Ok71Y0o9R7fwXr1VY/5Onh1u+zACob1gM3uuWwEGW3FRoTWqEc+
	RykdxG0WwpJSP6k/ovpvzFNNgLUGAQJp/G5Tllzk2xbr2ikCHdjnauKC7SpYO3A+AFbuoNfyeG4
	3UOxpzkF7QXcF2NoMgFJa3jv2g7Qcth4z2Nc7oHMlEAX9xrUuz07pnqrBXtllFM5uffdZ52o+F/
	ejPjVyF8F7sd92NdN8FhiNX8C2s/i9HWe0F4pomGon0lAcUiXvezCRivMwiH+lfQ/7/uOrP1ClJ
	bKDqYZQpe3vgDNyu3ibpOGjakfng/N09jqUS2Qarala8IGBuaDVqFxiBRyaFipAZ6Xh9Wc/SQhk
	gst5COvk/3cD/LrrGYroCsoRxzK6G8Rs0M63f2mzxrRfaWGHH6FUqDwgV2q4FsjJqPlWmpnsOSJ
	xRKDXR90ogDv0hNSd6YgGHVHr8GcUI3RWsyzMVZUcrCFbUXBknGSTVzsU5kNe4tEEk2JxgSGcm3
	Z8k//AzbIPIz6eD65j/ehV2b0ToCjtYzY50n+sBRY4INxqPXfHTCz/YmsUdMpap0yEj+cK8rE61
	ta9MMkKUA
X-Received: by 2002:a05:6a00:f97:b0:8e0:89a7:201e with SMTP id d2e1a72fcca58-8f274e29aa7mr27236017b3a.52.1798728226125;
        Thu, 31 Dec 2026 06:43:46 -0800 (PST)
Received: from DaejunLaptop.localdomain ([112.150.6.156])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm27501477b3a.44.2026.12.31.06.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:43:45 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: houwenlong.hwl@antgroup.com
Cc: seanjc@google.com,
	pbonzini@redhat.com,
	mingo@redhat.com,
	mtosatti@redhat.com,
	avi@redhat.com,
	vgoyal@redhat.com,
	borntraeger@linux.ibm.com,
	frankja@linux.ibm.com,
	imbrenda@linux.ibm.com,
	seiden@linux.ibm.com,
	gra@linux.ibm.com,
	hca@linux.ibm.com,
	gor@linux.ibm.com,
	agordeev@linux.ibm.com,
	svens@linux.ibm.com,
	nsg@linux.ibm.com,
	freimuth@linux.ibm.com,
	maz@kernel.org,
	david@kernel.org,
	tglx@kernel.org,
	x86@kernel.org,
	shuah@kernel.org,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	dingel@linux.vnet.ibm.com,
	kvm@vger.kernel.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zyr_ms@outlook.com,
	daejun7.park@samsung.com
Subject: Re: [PATCH 0/3] KVM: Don't treat guest reads as writes in the async #PF worker
Date: Thu, 31 Dec 2026 23:43:35 +0900
Message-ID: <20261231144336.444400-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231035628.GA98324@k08j02272.eu95sqa>
References: <20261223-kvm-apf-read-faults-v1-0-6264215e2c1c@samsung.com> <20261231035628.GA98324@k08j02272.eu95sqa>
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

Resending as plain text, the lists rejected the HTML version. Sorry for
the noise. The question about a Fixes tag is new.

On Thu, Dec 31, 2026 at 11:56:28AM +0800, Hou Wenlong wrote:
> For a read-only memslot, kvm_vcpu_gfn_to_hva() always
> requests write access and thus returns KVM_HVA_ERR_RO_BAD even for a
> read. As a result, KVM falls back to synchronous GUP before it can
> queue the async page fault.

Thanks for catching this. You are right, the series misses that case.

> If you're planning to post a v2, could you include it in the series?
> Alternatively, I can post the fix separately first if you prefer.

I will include it in v2 as patch 4, with you as the author. It changes
the same kvm_setup_async_pf() arguments as patch 1, so it is easier to
keep them together.

I would also like to add this tag to your patch, if that is fine with
you:

Fixes: 4d8b81abc47b ("KVM: introduce readonly memslot")

Have you had a chance to test it on x86? If so, I would be happy to
mention that in v2.

Best regards,
Daejun
