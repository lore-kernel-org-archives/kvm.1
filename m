Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480339;
	b=jq/Rv6u/5h+Eo6QHBZT9DMrXt5b2auH95YFaKvdxf2B1w18yCkDW5b5W1Y8aKbq+9zzC
	 ooHqemruiVY7ajPp2vhb0yuw+mIN/FpSAswdynlGEsp0QNz17gE/aMXwLmm0FbzEaOCA9
	 2C4sbySol5qCaEgB0n7Nu0I1vjOE2zYnzHCpQikPL/g0uz66NnAt9jP0vIR7r7S1mGvl7
	 rwz6JYYH0nrkz8lAGipu7LhfpuOSI2t5gVwXSOp8t4HrBzUBTb78NBwV3Wb0Qh049s0fn
	 h8dUj60ylvgTdIWxCyMRDFhZEH+vGLE5MmZTe9uPIk3OnxpoPZEP2pu5rlD2FPqZKYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480339;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:MIME-Version:
	 Content-Type;
	bh=UjIN3DS4jyeJBZXqlFxmyn3M53H92InRn37FEQ6n3cY=;
	b=1VSDGM1YcSA7RtiB9IGW7VpaTcaJa5a4W30Bue0B9UaCv5+wsj78elGeGKekygLMwLGL
	 rl8rLBH3fbPH+gsifh1xiZtb+NWOwSsgVvyISEvVcNCLQXybOITG3GJ80Ax0tos70/BOS
	 iwLUZXoHMhUBclOiwU7mAh9Fogg7tskvwsFe50elHvCR0dkcRcRmLuW7mCOBkHPqpG+OS
	 1knQBAjKLjgckXUI8gny45BGJ4QConV28RdEjKgWa9EryJoAT6QPISOIEA+fZmPvzm81E
	 KMbUv+ckVyOMostlX2sMjywY+WR8k4LaSldBDHtzVxdXJrVrOLep2CqH4x/Dygi/A7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FOnW6yBo;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YkyyBotK;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BFFA606A335
	for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 17:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BFFA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FOnW6yBo;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YkyyBotK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798480337;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=UjIN3DS4jyeJBZXqlFxmyn3M53H92InRn37FEQ6n3cY=;
	b=FOnW6yBoy3KVSiyRtjsv/i2YqQQMfJB57VThihgOaSUrUYyNlnlGYJifu2SaQAUIaIh6yl
	IcWq7B3GnaVV/yhBRe1YW6QEMNa5oja4X4uI9mNKckzmQOu1Lujf04PpQcfYla7w9+O10Z
	GxCRksAp7uR8/q4J+ZrJ/g0kJZpYAtM=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-640-m9Xxf8jUO0eqL8PSM_HOnw-1; Mon, 28 Dec 2026 17:52:14 +0000
X-MC-Unique: m9Xxf8jUO0eqL8PSM_HOnw-1
X-Mimecast-MFC-AGG-ID: m9Xxf8jUO0eqL8PSM_HOnw_1798480333
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bdb750b41cso40841005e9.2
        for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 09:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798480333; x=1799085133; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UjIN3DS4jyeJBZXqlFxmyn3M53H92InRn37FEQ6n3cY=;
        b=YkyyBotKEjj/M+u24DLuba5iCcqPQRN+atynFGtGpolwq4RZymVsiTneAWOxSZuLGu
         MIVOylWLSErC7TGn0Lsg3BsiVJL1ShDKu+IVq+NrERK112Uo0VDws//YqD9+tm5PWh48
         ghYfeFH1eV14CwH9Gkt6JMTeEcAh/Si8yxA5Mdb6+qXTFmkxOUwG24b9I3VbWpQLP8nn
         d/4WhivXEnGyWdFZc6yulZFW1KaMyqVtE/PWH259+8wsC8sTivB8//pml3zSMcAINne/
         w186Wbbli44PQ7Va9RaozwTYseMYvEMlX7YAGqatYsVMgjQvyO6Af4DvRNQoAm/WfxvO
         w0QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480333; x=1799085133;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UjIN3DS4jyeJBZXqlFxmyn3M53H92InRn37FEQ6n3cY=;
        b=TRG3Wlm4iCV044UVivYt7KGEloxFYc3VBRyRkh3TBApgL5Cgw6rpnxJtrYi3N9t8yT
         4rSIzy5LYRUzQOS4JEkS7h1ouIKXAiH0ag9e8flTeoNPuucQ0K5DYVDsOwr1T9CNV9S3
         m4iUYMAqINDYXbwqtCpNcqy1g9RRRTOnkjuYvs4TRrhloEkEMf5JyXJOqDsoFT9UHt/p
         AOG2FlhksE0wLklQmJhEA5ffWd3kpgQTP6WXl60z73wgoz/43LffMiZjgGlSgS/DIpi9
         boLwGvM+RIpgqUsrlTNyVnp1jw1m0Tat5c0n2JjjpZaFaablRVW5ct85FY5bYaMALSD4
         te2A==
X-Gm-Message-State: AB4q+uG5vJKKI649KIGC/+ezItlFczrtyFtVwPt9twGtUJgYe00ovPw4
	rjBHCao4oywIl+7DiNyRq8dVVzNB7TGG0n3oAUcx7z9c4hqe9NVu5/LnUL/amoXqqE5U3ynkjcN
	ZJcolUmCWcixzjazhM5lfrGoA+4hol9rQ8XA9bV0bV6P/Wkc2xh6WdA==
X-Gm-Gg: AZFdTZfR9E6CCVHAGe5wRlmwafzDKuUEdI5I4VFbRl/Q2XSffYc4Dg2PfTIGoQlQQD9
	7+YbYqj//qQxpvQo93GYUthpdh1yKCnZm6g98lbpoBJrbMbTLZPRRurCdj5IMgYoQA2+CEnCRDh
	zGTQ7F34miwmU5fbFPI9EO/sBTJeuqSwsWYBQ0WB2Oz2/rm8QMfhAA+6iebkt4ztBcqg5H9T1A/
	UFjEgUA9lG1aCDy3dWO8FFxZXj0sEI2hDhed5kRX8VUHNB5XDrnHOgKYK5BybWukutPLSEM58uz
	FvUdd18nXYvVQYQ9bgR9Uu9AbD9UAi9BgVwoAeD0167OZZHmJZB4RvJnrfFmh9a/XU0HJtm6ODp
	fYYlDWMnwsLauUzomvqfqa7Q4qiGl/FeImWH5z/DATE2XO8m7d4GAqMoznW1eu9EcuC5jTF7+Vl
	V1l9xKum5tEP+v37vaH/j0oA==
X-Received: by 2002:a05:600c:3489:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bdcf85be6dmr329075185e9.4.1798480332991;
        Mon, 28 Dec 2026 09:52:12 -0800 (PST)
X-Received: by 2002:a05:600c:3489:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bdcf85be6dmr329075045e9.4.1798480332688;
        Mon, 28 Dec 2026 09:52:12 -0800 (PST)
Received: from vkuznets-thinkpadx1carbongen12.rmtcz.csb ([91.219.240.17])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm566379855e9.1.2026.12.28.09.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:52:11 -0800 (PST)
From: Vitaly Kuznetsov <vkuznets@redhat.com>
To: Kyungjae Lee <holyting07@gmail.com>
Cc: kvm@vger.kernel.org, sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] KVM: x86: Don't write SynIC messages into SMRAM
In-Reply-To: <sashiko-outbox-287211@kernel.org>
References: <20261224104541.2811846-1-holyting07@gmail.com>
 <sashiko-outbox-287211@kernel.org>
Date: Mon, 28 Dec 2026 18:52:11 +0100
Message-ID: <kupy099i984.fsf@vkuznets-thinkpadx1carbongen12.rmtcz.csb>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="=-=-="

--=-=-=
Content-Type: text/plain

sashiko-bot@kernel.org writes:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] KVM: x86: VM-wide last_used_slot contention in
>   synic_deliver_msg()
> --
>
> commit 8d30636f04918a2f137154370bd0651c291bc922
> Author: Kyungjae Lee <holyting07@gmail.com>
>
> KVM: x86: Don't write SynIC messages into SMRAM
>
> This commit changes synic_deliver_msg() to access the SynIC message page with
> kvm_read_guest_page() and kvm_write_guest_page() instead of the vCPU-scoped
> variants so messages go to the default address space rather than SMRAM when a
> timer expires in SMM.
>
>> diff --git a/arch/x86/kvm/hyperv.c b/arch/x86/kvm/hyperv.c
>> index eaa44b68dcc58..b4e7d497db32d 100644
>> --- a/arch/x86/kvm/hyperv.c
>> +++ b/arch/x86/kvm/hyperv.c
>
> [ ... ]
>
>> @@ -790,11 +790,15 @@ static int synic_deliver_msg(struct kvm_vcpu_hv_synic *synic, u32 sint,
>>  	 * .msg_pending before checking .message_type.  However, this function
>>  	 * is only called in vcpu context so the entire update is atomic from
>>  	 * guest POV and thus the exact order here doesn't matter.
>> +	 *
>> +	 * The message page belongs to the OS.  Don't use the vCPU's current
>> +	 * address space, the timer may expire while the vCPU is in SMM and
>> +	 * the message must not end up in SMRAM.
>>  	 */
>> -	r = kvm_vcpu_read_guest_page(vcpu, msg_page_gfn, &hv_hdr.message_type,
>> -				     msg_off + offsetof(struct hv_message,
>> -							header.message_type),
>> -				     sizeof(hv_hdr.message_type));
>> +	r = kvm_read_guest_page(kvm, msg_page_gfn, &hv_hdr.message_type,
>> +				msg_off + offsetof(struct hv_message,
>> +						   header.message_type),
>> +				sizeof(hv_hdr.message_type));
>>  	if (r < 0)
>>  		return r;
>>  
>> @@ -805,20 +809,20 @@ static int synic_deliver_msg(struct kvm_vcpu_hv_synic *synic, u32 sint,
>>  		hv_hdr.message_flags.asu8 = 0;
>>  		hv_hdr.message_flags.msg_pending = 1;
>>  
>> -		r = kvm_vcpu_write_guest_page(vcpu, msg_page_gfn,
>> -					      &hv_hdr.message_flags,
>> -					      msg_off +
>> -					      offsetof(struct hv_message,
>> -						       header.message_flags),
>> -					      sizeof(hv_hdr.message_flags));
>> +		r = kvm_write_guest_page(kvm, msg_page_gfn,
>> +					 &hv_hdr.message_flags,
>> +					 msg_off +
>> +					 offsetof(struct hv_message,
>> +						  header.message_flags),
>> +					 sizeof(hv_hdr.message_flags));
>>  		if (r < 0)
>>  			return r;
>>  		return -EAGAIN;
>>  	}
>>  
>> -	r = kvm_vcpu_write_guest_page(vcpu, msg_page_gfn, src_msg, msg_off,
>> -				      sizeof(src_msg->header) +
>> -				      src_msg->header.payload_size);
>> +	r = kvm_write_guest_page(kvm, msg_page_gfn, src_msg, msg_off,
>> +				 sizeof(src_msg->header) +
>> +				 src_msg->header.payload_size);
>
> [Severity: Medium]
> Does switching to kvm_read_guest_page() and kvm_write_guest_page() introduce
> VM-wide cacheline contention on slots->last_used_slot?
>
> Previously, kvm_vcpu_{read,write}_guest_page() used kvm_vcpu_gfn_to_memslot(),
> which caches in vcpu->last_used_slot and avoids mutating the VM-wide
> slots->last_used_slot.  The VM-wide helpers call gfn_to_memslot() twice per
> message, writing slots->last_used_slot on every miss.
>
> In multi-vCPU guests using message-mode Hyper-V synthetic timers whose SynIC
> message pages span multiple RAM memslots, this bounces the struct kvm_memslots
> cacheline shared with slots->generation and slots->gfn_tree across CPUs,
> degrading concurrent memslot lookups on all vCPUs.
>
> Using a per-vCPU gfn_to_hva_cache (as record_steal_time() and
> apf_put_user_notpresent() do), or looking up address space 0 via
> search_memslots() without updating slots->last_used_slot, would avoid SMRAM
> without causing this contention.

I can't say how big of a problem the contention is but I guess we can
use cached access instead (like how we do async PF or VP assist). Very
lightly tested (and, obviously, AI-generated) patch attached.

-- 
Vitaly


--=-=-=
Content-Type: text/x-patch
Content-Disposition: inline;
 filename=0001-KVM-x86-hyperv-Limit-stimers-to-the-regular-address-.patch

From c5bbcaf41e2c7e49664c451c2b874785481cecc0 Mon Sep 17 00:00:00 2001
From: Vitaly Kuznetsov <vkuznets@redhat.com>
Date: Mon, 28 Dec 2026 18:47:26 +0100
Subject: [PATCH] KVM: x86/hyperv: Limit stimers to the regular address space
Content-Type: text/plain

Signed-off-by: Vitaly Kuznetsov <vkuznets@redhat.com>
---
 arch/x86/kvm/hyperv.c | 36 ++++++++++++++++++++----------------
 arch/x86/kvm/hyperv.h |  1 +
 2 files changed, 21 insertions(+), 16 deletions(-)

diff --git a/arch/x86/kvm/hyperv.c b/arch/x86/kvm/hyperv.c
index eaa44b68dcc5..60369556fe3a 100644
--- a/arch/x86/kvm/hyperv.c
+++ b/arch/x86/kvm/hyperv.c
@@ -308,6 +308,10 @@ static int synic_set_msr(struct kvm_vcpu_hv_synic *synic,
 				break;
 			}
 		synic->msg_page = data;
+		/* Note: kvm_gfn_to_hva_cache_init() always uses non-SMM address space */
+		if (data & HV_SYNIC_SIMP_ENABLE)
+			kvm_gfn_to_hva_cache_init(vcpu->kvm, &synic->msg_page_hc,
+						  data & PAGE_MASK, PAGE_SIZE);
 		if (!host)
 			synic_exit(synic, msr);
 		break;
@@ -775,26 +779,25 @@ static int synic_deliver_msg(struct kvm_vcpu_hv_synic *synic, u32 sint,
 			     struct hv_message *src_msg, bool no_retry)
 {
 	struct kvm_vcpu *vcpu = hv_synic_to_vcpu(synic);
+	struct gfn_to_hva_cache *msg_page_hc = &synic->msg_page_hc;
 	int msg_off = offsetof(struct hv_message_page, sint_message[sint]);
-	gfn_t msg_page_gfn;
 	struct hv_message_header hv_hdr;
 	int r;
 
 	if (!(synic->msg_page & HV_SYNIC_SIMP_ENABLE))
 		return -ENOENT;
 
-	msg_page_gfn = synic->msg_page >> PAGE_SHIFT;
-
 	/*
 	 * Strictly following the spec-mandated ordering would assume setting
 	 * .msg_pending before checking .message_type.  However, this function
 	 * is only called in vcpu context so the entire update is atomic from
 	 * guest POV and thus the exact order here doesn't matter.
 	 */
-	r = kvm_vcpu_read_guest_page(vcpu, msg_page_gfn, &hv_hdr.message_type,
-				     msg_off + offsetof(struct hv_message,
-							header.message_type),
-				     sizeof(hv_hdr.message_type));
+	r = kvm_read_guest_offset_cached(vcpu->kvm, msg_page_hc,
+					 &hv_hdr.message_type,
+					 msg_off + offsetof(struct hv_message,
+							    header.message_type),
+					 sizeof(hv_hdr.message_type));
 	if (r < 0)
 		return r;
 
@@ -805,20 +808,21 @@ static int synic_deliver_msg(struct kvm_vcpu_hv_synic *synic, u32 sint,
 		hv_hdr.message_flags.asu8 = 0;
 		hv_hdr.message_flags.msg_pending = 1;
 
-		r = kvm_vcpu_write_guest_page(vcpu, msg_page_gfn,
-					      &hv_hdr.message_flags,
-					      msg_off +
-					      offsetof(struct hv_message,
-						       header.message_flags),
-					      sizeof(hv_hdr.message_flags));
+		r = kvm_write_guest_offset_cached(vcpu->kvm, msg_page_hc,
+						  &hv_hdr.message_flags,
+						  msg_off +
+						  offsetof(struct hv_message,
+							   header.message_flags),
+						  sizeof(hv_hdr.message_flags));
 		if (r < 0)
 			return r;
 		return -EAGAIN;
 	}
 
-	r = kvm_vcpu_write_guest_page(vcpu, msg_page_gfn, src_msg, msg_off,
-				      sizeof(src_msg->header) +
-				      src_msg->header.payload_size);
+	r = kvm_write_guest_offset_cached(vcpu->kvm, msg_page_hc, src_msg,
+					  msg_off,
+					  sizeof(src_msg->header) +
+					  src_msg->header.payload_size);
 	if (r < 0)
 		return r;
 
diff --git a/arch/x86/kvm/hyperv.h b/arch/x86/kvm/hyperv.h
index 622a6553e9ac..e967d7ea07e6 100644
--- a/arch/x86/kvm/hyperv.h
+++ b/arch/x86/kvm/hyperv.h
@@ -44,6 +44,7 @@ struct kvm_vcpu_hv_synic {
 	u64 version;
 	u64 control;
 	u64 msg_page;
+	struct gfn_to_hva_cache msg_page_hc;
 	u64 evt_page;
 	atomic64_t sint[HV_SYNIC_SINT_COUNT];
 	atomic_t sint_to_gsi[HV_SYNIC_SINT_COUNT];
-- 
2.98.0


--=-=-=--
