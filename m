Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040271;
	b=VUmlsMaQPqDnKw2OKU30EudpbP4x9HIB7h4FEkavbw0hHRKWVDvy87rm3tBQzMA6VByY
	 9dz4dEao23HzIIF8cl7C2+KG3CDOp2N7aUlaI/ICd10q8zrk+VfuZ1wK/6/zNiSzSATmI
	 K2lCZCvcOWszjF1CLJrxPBxw1X3FVhXtXY/wRSOCTdIANzeUPQ8w8UMXYyKGDS7q5+pdD
	 OlJiRIsZHR1UiA0rt6luaMM/XzP8qdfBskaDGHQ36G7rGeahtq8NFl+ravFxsEP59NDjv
	 0f1Ae5mv43xqyBnswYYdmQE3IzBNksfbp/baxl+yUvPrLwQduoTHv6fycAPwaw40fmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HHX7I+Jdx/AiXZ/XkzyNPqHcyD47PmjXcu6xv5y1/Z4=;
	b=xLtv4+5i/ODTRIJVKsWeT9XggiIK5FN340e7PQchOl22QzafMqErDGJzQODYXOZDjwlo
	 J14cV+L4tomsPSkH8b29SgG3CbaWqueJQ7IaSm9nQugHDfDH6NKls7teKabnn7CQhBROP
	 tDHi6uOX8HP4B/qmA5F3U0PnFm5vY1vxjcMfwhfirN9aeBRZzWlG07KqIOVrWV5D5C/Ov
	 ul/CCMzh8wEuvkcUDLa9ef9IQ+RsOtqtb3dYz111jFgqDjG1dxzMh4Z/Oe0AqBoCtOJsK
	 JAOGHTW7BzMsh92dGYEcHLkFHoWMGDEyXmezjfBG1GNt2bOTmdAq5GGZTJnhf8RWeaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PoQhrTlC;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61538606A31C
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 12:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61538606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PoQhrTlC
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so84876035e9.3
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 04:04:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796040270; x=1796645070; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HHX7I+Jdx/AiXZ/XkzyNPqHcyD47PmjXcu6xv5y1/Z4=;
        b=PoQhrTlC6ICol/OVjpW+qR0xZjcnSSrvnQisPQyqsRhlkSqZTJUs26NmmUmS3AaP83
         ASpZZppjMPnLkSSAhK3hWPF+Eh5JDLEEta9+chpJdxAHFPhSg5KcOV7f22yeKsveUi2+
         2jAzEHWeSV8JRWy4TJXZ/lBd03sguN+oIpw1oBXoDxXtviVErA0re9YRuB5xz0QLggWW
         2HTaI5cFjoQi95dzDfG6MiGNwZWdj3Ii4ic5P7LTO9ONkzg4/qSALbeqE/RMYMbtdlpz
         rCK/AaF/clCHq8SbmwGF0JxuMIgiyS1Ey2TGX88q0ZKcky6t31l8BF1gi9yNxcRAysep
         7Q7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040270; x=1796645070;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HHX7I+Jdx/AiXZ/XkzyNPqHcyD47PmjXcu6xv5y1/Z4=;
        b=g81/isP2dO/DV1jIBmlinAIU/z3uqODOpNycxTrS4uhBUPQ1KXf+5FTDODxtVt8g/X
         /QGSqHXKWt2k2sQTTOR3988lSfefp7hYM9Rv9C6SfNm2RkSjI+8oJ0bOgBGXz1SdKGB5
         JNR+3YhM0AabrvwXNlxBeXATLEtO3RUAn5cAdHCuZSBC4VtQuBByLZvI0e5/O98CqUf5
         mHs0eRhe1OwA6vHGCvnznq5VowG1ttYEOmdtUxLlidrlG15O6tBYw5aD+wEdqCkFv7oT
         tg1ty6EKGuBSZzFBD4b0tUpRzriamUAibT490qO9YBwZB0Ul9R5uldltTmkV08GanJXL
         EoSA==
X-Forwarded-Encrypted: i=1; AL+hErH0K+XatHNc7ZTOICV90NdFuFnTlYB6NprAD9+xfjOU/1xx00Z2VaUyWuKngNFKS2UGTJs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+34FJ8FbFKpWNB74s/IE1JQP1wy9QPxO9Yja8IqlcTZOBOjKcp
	1Rv3P2vaAmgtIlEZWlBiU2MxOtJRzpeA+L9wzTutLpRyiE2i15wmRMVr
X-Gm-Gg: AZFdTZdvdpgByUFLjfWtdt+72okGWjnjala+Yl1XRF0k+arDtAb/b9IKQZIxl7Tk9o/
	/1os74o0O0PtwZXpv9xZEKdgj0/ME2qxKoixK49OsFCpjRMFgdvvzFEtgkp8w/X9K7zH8sHoFsr
	LbzyEdvikmeIHfWBuGZ4TQ0lgpTmxJd4O2AY8UrtRpx57tvVXki6KPbn0yYsRjeEShAG5oOs64x
	4jZ6+C4dPUC0xkG0viDFqalvOBtvdcI4z78ISh2JW2a8msSdxyzXktemdLI1gkKWk7by6bbUfCa
	qeABArXuSmSwlmo3xUlclbYTLKG6wbxGnUjw/wOwHeoSYNX/NjZAJreNT3YNXjboqOu/1OOvUxe
	Gr7kg8dqHPYfFmRc3BQfK5QSRpZU7TJ+6xZqE/kWD2TQmgbYcVTmdNLH/SbTMclDorOlepLBv+E
	1HKENZ383Wgft6zyoiv/CuZ1T0aPBUQrekjrhrkrzMkq8bXtuacsJh7lzKqSe0Y+a6NKXTMZs7j
	NVKibwXAjxGTSPq2eMMpW9Cgx5Jox8OR84+AiH/8jjFTFEo0+9qfm42RcsLVDriha2tIog2gkOG
	ejyU6oYUqQzB7M6CxVwJztKFwOU1Z5Gt1hifBK969KmA7Jbr7wtOSuLyhetRpq0zbb29lFwlSJG
	pL0I7uZL1yKiA
X-Received: by 2002:a05:600c:828e:b0:4a1:cd83:b23e with SMTP id 5b1f17b1804b1-4bb88786ddemr612526455e9.0.1796040269444;
        Mon, 30 Nov 2026 04:04:29 -0800 (PST)
Received: from ?IPV6:2a00:23c7:df82:3001:8e3:52db:f145:4055? ([2a00:23c7:df82:3001:8e3:52db:f145:4055])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm1032693985e9.3.2026.11.30.04.04.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:04:28 -0800 (PST)
From: Paul Durrant <xadimgnik@gmail.com>
X-Google-Original-From: Paul Durrant <paul@xen.org>
Message-ID: <2cb0d0c8-602e-4c4a-bf12-ca61797b34e4@xen.org>
Date: Mon, 30 Nov 2026 12:04:27 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 08/21] hw/i386/kvm/xen_evtchn: Fix off-by-one in
 do_remove_pci_vector()
To: David Woodhouse <dwmw2@infradead.org>, Paul Durrant
 <xadimgnik@gmail.com>, qemu-devel@nongnu.org
Cc: xen-devel@lists.xenproject.org, kvm@vger.kernel.org,
 Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell
 <peter.maydell@linaro.org>, Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony@xenproject.org>,
 "Edgar E . Iglesias" <edgar.iglesias@gmail.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Marcelo Tosatti <mtosatti@redhat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Jason Wang <jasowangio@gmail.com>, Hui Peng <benquike@gmail.com>,
 Mark Syms <mark.syms@citrix.com>, Feifan Qian <bea1e@proton.me>
References: <20261124232247.23169-1-dwmw2@infradead.org>
 <20261124232247.23169-9-dwmw2@infradead.org>
 <8e8fa5ae-f30a-4e38-8aa8-cd46e3b4ca31@xen.org>
 <51d6301de00d83468af889fd4eda0e9cadf23ec4.camel@infradead.org>
 <7bdf9aad-dea6-4073-97eb-1c5d2535c9ae@xen.org>
Content-Language: en-US
In-Reply-To: <7bdf9aad-dea6-4073-97eb-1c5d2535c9ae@xen.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 25/11/2026 13:31, Paul Durrant wrote:
> On 25/11/2026 05:03, David Woodhouse wrote:
>> On Wed, 2026-11-25 at 11:16 +0000, Paul Durrant wrote:
>>>
>>> I guess I'm missing a subtlety here, but the test only fires if pirq is
>>> a multiple of 64... so why is advancing to the next word by adding 64
>>> not correct?
>>
>> You're missing the same subtlety that I missed when I wrote it in the
>> first place: the loop *itself* does pirq++ every time, so when we do
>> 'pirq += 64; continue;' we end up adding *65*.
>>
>>      for (pirq = 0; pirq < s->nr_pirqs; pirq++) {
>>          /*
>>           * We could be cleverer here, but it isn't really a fast 
>> path, and
>>           * this trivial optimisation is enough to let us skip the big 
>> gap
>>           * in the middle a bit quicker (in terms of both loop 
>> iterations,
>>           * and cache lines).
>>           */
>>          if (!(pirq & 63) && !(pirq_inuse_word(s, pirq))) {
>>              pirq += 63;
>>              continue;
>>          }
> 
Given that (in off-thread discussion) this seems to be the least-worst 
way to fix this...

Reviewed-by: Paul Durrant <paul@xen.org>
