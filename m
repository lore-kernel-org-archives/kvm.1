Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682615;
	b=Svz2gIlj2UQvayVa9BwQOVTjmImHhWRKiwdVfWZvJrRg4XC/w727sbrI87GCi7c+FaTX
	 qF69tB3XYZr0jyGEnREduJT4WfCK2P0Xlm7miafPTnL4jypQXU29ZAnirPnsQrPCa2Zzf
	 x4hlLvnDiMzagH7mMjXZ0Mo2yQk/FicCnmjrkGsAgjvvHIx+vXLGQR0sYWBAVCaAIBUzS
	 MIEwCVXg1hIeGxhFpwHY0SxZen9VPckItSCciLF35H03F4q9I/5cLJhPyLM1zdvdjCAoA
	 rNz2tq5xlN/J8LB2pGPn6vShqV9p5LgSRUTdLmAZfZhqxNQx//HHNJ57KjDbB/PPwig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=6wpxzflIguFR4Zt1wRCcyYpWiyRtVv3Bo7h82tQPIBQ=;
	b=Qb+Jh3KLSuzn1oVUsy6mW8N9CsD3uaAZ3/kqatx1nvj6qDhoIYhcuD4pZyg+K8i2Cpdm
	 lg3wDSzoMvTmR5+Nkd3iYxiqxnoFu9CUX3LNO1kJwPmTHmS1qt2lN5Wr5Gw7A96fc+S9+
	 mtW/C9Fc5VyEpP5EUb2AohiQQEhznjnwnRr8npvySPAqVBOuv5UugqtuCIi4Ht0+eLinJ
	 fIZXKhW098LEEeg1UEJzBt1A7r7sFh2poKnVJFG8lNDKncCsX8t3Vol3Uew4UPvx0FT5E
	 nbS/FQiaiQRYGNYaZHKNTI+17HYVRZaneYH7+hhboEE3vbCWaerF2HkCRvxu7Ax33Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RGNgC97p;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7F1606A338
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D7F1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RGNgC97p
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdea3a64d1bso3492000a12.1
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:30:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796682614; x=1797287414; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6wpxzflIguFR4Zt1wRCcyYpWiyRtVv3Bo7h82tQPIBQ=;
        b=RGNgC97pQsCZ+ADnsSTsK8WuDbZLLzCLCZxYIINUDWOmFv2/0EzlaQ+o33GqqGkSDM
         RbcD1isvhUmpZ350qKFnoBG90UV16HTaDi9ROxUBGCnqGukvS4vNRz6u91ybzJBw9La5
         mSbfiC6LOvIO0+STgAtlZMy7Qsui3kax/lAurqFXh31QCQIr8MkRpvgp+ibUkKBUKTDs
         C7blGY5rUz13hrdPcIt4grwnahanQjuleKBZ5Wbq4G/dZcanzAAUnyUpdsWxvWge9h9n
         C4ZKJ8uWQAkmvg8SkOe1/3UihMcAYsw5KF9MTAmJFLzU3sWtliYQuVBHpF9Ej0iHNnir
         iS1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682614; x=1797287414;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6wpxzflIguFR4Zt1wRCcyYpWiyRtVv3Bo7h82tQPIBQ=;
        b=eSgxpKoS6t95Q4alQQtIWqe29g7/Nt9X+hq2hETMOBGHVDKq3xxtnEZCq/c8Mz/z0o
         azXhn+F8p0tuXcjrntQGoJKqICb8FwnMKGd3ieM0z74T7s3EDORr2FN0hsBa0uBl6EW/
         IZlnCHlnaST9blcosV1IxYAKgfHAwvCq6ZMKJFN6i1LAK4EcwGoZWoEXlKgvHkkE39MD
         IJ42nETwTUaSWHGhVWIeOixR4dwoVGJwcG5e28CmKmcVCGRpWncUY3d08tGf8drJD0fI
         g0jvdRCNmDcYsseiqZ75nXv/jBpFFKvyUo0brjTvQlLVDSc4PSK+vpZZb5Gdrhh1sMvh
         wFDA==
X-Gm-Message-State: APuU4Z+yD5av+Xk1aFcvLK5WW9rop3xDxlkxYYNUYxOYPz3h7O+W46HY
	/tMDBlCgjX/jQZaDhKJgWnHBnPrErAQn2YEmksxISLJIlpo5vlr62YWiY6b54RX2tyApK1AfT98
	TNIeBjA==
X-Received: from pgmu25.prod.google.com ([2002:a63:2359:0:b0:cde:b74d:6da8])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:da05:b0:3f9:7db7:735d
 with SMTP id adf61e73a8af0-41562b1641bmr12386653637.36.1796682613624; Mon, 07
 Dec 2026 14:30:13 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:53 -0800
In-Reply-To: <20261113162556.461390-1-seanjc@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261113162556.461390-1-seanjc@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668148119.61283.18258374502451808300.b4-ty@b4>
Subject: Re: [PATCH] KVM: SVM: Sync CR8 to the local APIC after marking the
 VMCB clean
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	"=?UTF-8?q?Carlos=20L=C3=B3pez?=" <clopez@suse.de>, Stefano Garzarella <sgarzare@redhat.com>, Chris Oo <cho@microsoft.com>
Content-Type: text/plain; charset="utf-8"

On Fri, 13 Nov 2026 08:25:56 -0800, Sean Christopherson wrote:
> Sync CR8 from the VMCB to the TPR *after* marking all VMCB fields as clean,
> as syncing CR8 can toggle the CR8 write intercept and thus mark INTERCEPTS
> as dirty.  Clobbering the dirty bit can result in KVM failing to detect CR8
> writes if the underlying "hardware" uses the clean bits to optimize VMRUN,
> e.g. when KVM is running on Hyper-V.
> 
> Failure to intercept CR8 usually manifests as hangs when running Windows as
> L2, as KVM's view of vTPR stays high and so KVM never injects pending IRQs.
> 
> [...]

Applied to kvm-x86 svm, thanks!

[1/1] KVM: SVM: Sync CR8 to the local APIC after marking the VMCB clean
      https://github.com/kvm-x86/linux/commit/a7ca78c2d268

--
https://github.com/kvm-x86/linux/tree/next
