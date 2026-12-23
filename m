Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052031;
	b=iykG0Il13TK24kRBLoRekBHcVJIZ7h6AioEDWMDWy4XcgZjV7PZ2gCgfTYkIARGZjJtF
	 pd5JQ09HP/aVubNQARmESnKuhtTuVEE134pl5/Xc3wKnrBhJNLS452JRPhPaj9zHGqjV0
	 J383Shqtb72wla5X2LNfEptQb+UJsay365IjpaeOhGcn8r/ugPW3ZGJmETDIU1QLpeu8C
	 NGaUtOHRxnOj0DqCy4GxdCsNwmHkJlPhg3XeE++q7OcVcuVMXaMiry3r9ACB3IoQeCDIR
	 1cIGDX4FDAbCHIVz0Asr3O9Av9PGumcFQCYvLXLzBqx0orzN3DyaZLlnjx38/FIgvag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052031;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=YSOH24EDr37gSi6Xf83ALLyqGEhBBqJf0IKn0thw+So=;
	b=h0xL9/lNqy40ukZgF3+lBbOfHYb+K/8fgEWGraZquA0FRd90oAOi+FJJ/PG3oeefOM2n
	 Bosio5N1vg5BvSzXvuXMbKRFjcbJWBFDhIo8maWldlZefgJLULBTd73gMaMxg1HmPldxV
	 IEebeScKv1Uu9l+nZc6cplnMpMWjRU+JxKomY3ayvlXEmqW9FZT9rchwQj+nXFNPqLt0l
	 nWrGP7CwBDaHmcsdyK3NWj6g6dQWSlVEFPsKVyhfM7K7PcNwjEZDB0NBco1EMAMXx16pE
	 eeGNcAmU2hXH85RML/Vtl1+3CFQTdLPg4JrN2//Q05dvPk8zsQ+pMr2GK3O9+cTvNjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LyTe7dPr;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KepUX4D5;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B9A606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 18:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LyTe7dPr;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KepUX4D5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798052030;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YSOH24EDr37gSi6Xf83ALLyqGEhBBqJf0IKn0thw+So=;
	b=LyTe7dPru6EbtLAMdsGx158xoanmXaHDpnG4+ogl/uw0HxIEE/1TE6PXNj6R+lydJIMAoa
	gaStYH+zo6zWN4OhiHx0yHbMSAR9YcyHQQsCV5zXh0ZGf9c7BPunQF9KiJmfwIk6uK9mqv
	Gw9UuoOxOTaVF9NSjV5jVGitMd5Dnic=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-518-JlcKAxYvMlu0X9Fcuu5crg-1; Wed, 23 Dec 2026 18:53:48 +0000
X-MC-Unique: JlcKAxYvMlu0X9Fcuu5crg-1
X-Mimecast-MFC-AGG-ID: JlcKAxYvMlu0X9Fcuu5crg_1798052028
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94c91069873so390329885a.2
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 10:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798052027; x=1798656827; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YSOH24EDr37gSi6Xf83ALLyqGEhBBqJf0IKn0thw+So=;
        b=KepUX4D5LUzWEjcDsQrOwhAmt2ob3Bb4IaQOQTC6rC97nZk4erJ4gBBO4UScUGUjR5
         hFCa6yRlkUqlhHb22vFcGR0lulXKNV55RXlanAVQnuVcy4e5k/AVsLqyzh8+ThWxKelZ
         JZW3k8HWWzBbZa4VYuU8tuNIslFzfWGfyto7bnKrkD/4xzu+qaTIbp2A+gDDm36OYQH9
         arhdosTWDuIYPqvsL8Uih7w3Fqg+459Ves011j7eOeOc3wThFw3oxeb8WVD4XARkAInM
         PT+3x6as+OTb7w0dnPZHN+T0RlqYI/+WTtLUb2/GPpcX01ZAxWw11fJ7DD41W0PcD8+X
         aI5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798052027; x=1798656827;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YSOH24EDr37gSi6Xf83ALLyqGEhBBqJf0IKn0thw+So=;
        b=NFUy7/ecdNWkq38Phl4qajAYKd6RBmWjI5tGJ0rTlNNQpQ4wCKKbzPY3AboutGTShZ
         tZy1owpJdBksGb42Dxtf3p3im3NVfVhsMY50WU1URemwV+kDeCvwFsdtCBSnLgUQOiMJ
         p86WGy8EcKdF8rhOVgvYatwnacXaxPFtKVKkB1kb5iNp3umry0X3tfeGg6Gyav5QRNBt
         Z4jnDlBb7yR6suyBDxSJxCOmnF71JNfsoVAXPWJ1xSPfKjgrYxukD4XH8UG4vawxmalH
         LAKS+TEthxHljwO+eNIKOPqUjxqK18lr2emKwBpU+ElSv1cP2jruGr/BN5E/JWmetEqo
         U6ug==
X-Forwarded-Encrypted: i=1; AL+hErE0T8bJxGEtVjhmio7PQdlUgscJBiqlg5uc7tujOG2V3cMy6199h4dAHFawexDh01iJpBg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgYjZUACcF9HRRqkpI4s6V36h7+8KcVOlfOjITGjpVNvxKhqnx
	L42GDjbl928Psn0cNfbEFnU/ELCudGPenBtpDl082edkhcb2KeHmjlsop954Ebujd2MxCru0UnO
	jsBn4CEHq8FMXfcL8OFxvcqNQeNupoXA1LBoh2OzN30CK8aMcLdSBUA==
X-Gm-Gg: AZFdTZekLih8g/PFfEDofXV5Y6QFTs0Dsym1sXO2s5yvC5EodUg1EHeG+h5alFF8Zxp
	M5PF/4f+EgMJR81lR9cfUKaY/hSDhs4e1eoh9v4Ze0vH/BWjksaC6YDTZFR8HA5EXikhAvzRRMF
	oDTcdMekmhxFYBHTQSRr+540VKCaFhPUk6yt+MYoaDC8V3XoxV0naeTgWRN6zTN4EsM+rieCjqq
	Mkv+XAoAc5W97l9LxGSZhl+ltzF+5BnwdLlfn/S5n1GSpQpR0QRkeIZT1VuKME65a7/xlu6DtUa
	kUQdZR82frrakp1ZNV4MzMgvBABTUxALIDCcDQYr55CnZuKpORGZgWfc8mV+h0Nze8HFWV9gygx
	goxwZws+nmUeISpB5HRpRnGFgMJYCNpFoFZeDFKf3BcTCqUOFUmegSQQ=
X-Received: by 2002:a05:620a:4c96:b0:94a:9a6f:a9d2 with SMTP id af79cd13be357-9562cbada5cmr799705085a.46.1798052027483;
        Wed, 23 Dec 2026 10:53:47 -0800 (PST)
X-Received: by 2002:a05:620a:4c96:b0:94a:9a6f:a9d2 with SMTP id af79cd13be357-9562cbada5cmr799702085a.46.1798052026991;
        Wed, 23 Dec 2026 10:53:46 -0800 (PST)
Received: from localhost ([142.188.212.246])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15dc4sm112661376d6.7.2026.12.23.10.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 10:53:46 -0800 (PST)
Date: Wed, 23 Dec 2026 13:53:45 -0500
From: Peter Xu <peterx@redhat.com>
To: =?utf-8?Q?C=C3=A9dric?= Le Goater <clg@kaod.org>
Cc: William Roche <william.roche@oracle.com>,
	"Duan, Zhenzhong" <zhenzhong.duan@intel.com>,
	Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
	"pbonzini@redhat.com" <pbonzini@redhat.com>,
	"richard.henderson@linaro.org" <richard.henderson@linaro.org>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
	"david@redhat.com" <david@redhat.com>,
	Eric Auger <eric.auger@redhat.com>,
	Peter Maydell <peter.maydell@linaro.org>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Pierrick Bouvier <pierrick.bouvier@linaro.org>
Subject: Re: [RFC 0/1] Poisoned memory remapping may corrupt an outstanding
 I/O
Message-ID: <aywYuUrKyVGQzbTI@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261212215858.608765-1-william.roche@oracle.com>
 <856eef30-917e-4b75-8f76-f5871f2bc4de@oss.qualcomm.com>
 <DM6PR11MB4010E8AC96D9DBB1D9BD87FC925F2@DM6PR11MB4010.namprd11.prod.outlook.com>
 <f84ce5df-918d-4c96-a12e-9dcdbf67c800@oracle.com>
 <ayvjkMhuW9AK7lQ3@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <6cbd36fc-0d0a-42c2-b22d-eaede8876296@kaod.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <6cbd36fc-0d0a-42c2-b22d-eaede8876296@kaod.org>

On Wed, Dec 23, 2026 at 07:29:54PM +0100, Cédric Le Goater wrote:
> So we need to walk each VFIO container's sections and do a
> unmap/remap at the right time.
> 
> CPR already has a mechanism that reinstalls VFIO DMA mappings
> without a topology change : vfio_region_remap() calling then
> vfio_container_region_add(remap=true). Could we generalize it
> and call if from an exit phase reset handler ?

Hi Cédric,

What I meant in my previous reply was that we can split the two problems,
where for VFIO we can still keep the poisoned page around.  I hope it means
after the reboot the VM will still have most of the pages available so I
thought it wasn't too bad either?

VFIO problem, at least for now, can be fixed by teaching unpoison code to
start using ram_block_discard_is_disabled().

Even if there's mechanism to replay mappings in VFIO, there's still the
challenge that if we move unpoison to be an exit() reset, then how the
VFIO's reset should order with that.

Thanks,

-- 
Peter Xu
