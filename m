Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671334;
	b=jVXrTLcpMBvG6hdukukHDIcuhSkihsCJ66qwvwQInFGhvXElywUifEezJqFYNEeAGZtU
	 oBsvPh5a0ABquchIMl83O6THCraoyFw3DY5uJAfTEMg+tU388itDk2BKzzCKHOo0XYoJq
	 jfCT/Y7wQI+iGGFMLj60sMA0Cuo8DGXg0t0aQw5DrZrZ4/aIY2680E4zwm2aSwivoAgv0
	 Y5eYXywj5eleF1C4ImZ7T8glywIoNw4i1v5sQFoFAlHkz0n/HrSoqZPvVrfO/5fmE7S/T
	 mv0BtdBEZ6mDbFnBKlXErH2IQz69akKihVjRmBmpqN9QMurMj3D/1RhSyhzTWEJyKjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671334;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LG7kKge1NBAdraTBUtzNg0CFwMVr24zHeAYT3M0Kkvc=;
	b=4id2rDstSrFE5wN/4WSG6xvln7zPfcYwKSyon5n7e+JrAENWXFGzO22Un/wrmfCUeMiz
	 m4L24jItuEx95fxOCMgLyK6zpGiEM/mStZ3GlYcrb+amIJAusqpHnaifYQ2VWjButrqLs
	 xUMdrLFwcWnf4ZxZM4xuFMi9ZKAwqXycv+d4oIQRveX22gB9wh1TMhQFEPOwKaFDU9JrH
	 l2Cd6+y9kvE8izell8uRdjPLF3R8V+2wKIpepNfJ0IOzQr9JociF1R17M+JMJOXNHUGvv
	 KcIwjhikyXyPTNOjIo24qdAkFHSJ8SOWR+zIohI3V1zO80OQ7do5QsB7Os28g1/Bqqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JepEfCYI;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XQmMB1Qp;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57232606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 19:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57232606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JepEfCYI;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XQmMB1Qp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796671333;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LG7kKge1NBAdraTBUtzNg0CFwMVr24zHeAYT3M0Kkvc=;
	b=JepEfCYIcoaf9XLVSldX8DOitTJEnvLSAVDBfGWzYoRA7YBBsjdlQM84jcwkuKbSi8Rhl7
	xsDp25Hj3gE9VdRs2MK7j0YGasafNn7lUME8j+ELUZNfLW9TX7fcvcSxAWs6Dw35OyBj9W
	ZzkghgYfUGJBaxWhAb+OuEhO6c7Pjds=
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-652-Y5R3sTNROPum6im52TZVDg-1; Mon, 7 Dec 2026 19:22:11 +0000
X-MC-Unique: Y5R3sTNROPum6im52TZVDg-1
X-Mimecast-MFC-AGG-ID: Y5R3sTNROPum6im52TZVDg_1796671330
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e2a69fd42so68510991cf.3
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 11:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796671330; x=1797276130; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LG7kKge1NBAdraTBUtzNg0CFwMVr24zHeAYT3M0Kkvc=;
        b=XQmMB1Qp5zcZVteT+YdbvgHtWO/RY/Rg9G25qlhQbZXjiYXYISxcp6zM6LVMZAWXE4
         TiH51TRFQvBuQMkTbkkCHuKlI+dJhxzVfsrqxC1oMHzvSBwLhW7TsdB2IW1vgJLa2Yyz
         N+EKBmQVYdjctXXsYArXbI7tQMHcTVkRWwXs4mirTwIT0TawD0vTLjcoiFJ+jNGGYEUt
         GyrK+YnA7GsCRJehnDgotXlr5V2Mtu1ptW8zRqT9ocBp6iz3NoZ0nwwGChR6mBK+5er+
         62m1FV4wg0HBKpmcVbDqtqHiqb03TkKGR8lI2HF8wTVhp84LR6JDwIHxpFQTkGVqkYXn
         a9ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671330; x=1797276130;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LG7kKge1NBAdraTBUtzNg0CFwMVr24zHeAYT3M0Kkvc=;
        b=zG5Tm8Hn0oAShL8QGkCSIw+zQ0FF5cCUU1UBs2G779KPzjQlsLZBaLMDiWrbeeITR4
         lNpnsNT0ig/xeqz5ytZITb8LxT9zcWHMM5YRGD2ZZml8EKM82uLjX4A2ymN+bM4+P+8+
         9ph9aEXrDrtUwZv1oE9fXDLIfKOZsu3FUURk7J44m1RvfAq9PgfEFS+uDSwNTkyYOmIC
         MI8uWOAM83sSrcb+hNcOCWpf79xxYCK557Ivh9rIpaaTaRgekig1NqfSJrDO3AcyVUgm
         kKtu1WC3NM3HN/0sFUENoDK6R2STArYcFbhawea2we3ro3kdzKUmPkSKCTsYzAp9U6ml
         XTeg==
X-Forwarded-Encrypted: i=1; AL+hErE44jX96UMffZR++1ptA74UXXUQfpbxrDzWPaoEelhpFwj1AlXX5zI/McdkEddKjl1QB18=@vger.kernel.org
X-Gm-Message-State: APuU4Z9T/2yoTCrOUVXnVQv+KuRsBpNe7hJAB2mLQyEZDwvqgZ2vcoQS
	Qu2TQ9l4FoFftqB3HtEPp8TrjLiweFnfu1RZXje8Gv9RlMPTRNSdqeY08tCwVtIIUqv4XMWCGMy
	y3dnh3OaAoj7eigVRKnzjFmdHmhJ98DDC6huxALprgQ9gkp9c1WAODw==
X-Gm-Gg: AZFdTZeMNFg2Aj9nAb3LCZ7CdpPjVcVejG+DFWcFS2GbIuETclh5PmESFdX/vgwX4HZ
	JXHciU1XGqY892Fb1FEHGwYn3IT4vuvQvxAlkXzR9kHi42kjxoADe8rZT0SqKUB6gBVRuT6tims
	2uy4hTz3mKp2PsGkEv5vgOTN6tDpXGa8g8z68IMA5b9Ub8mPRXRk/wTtlOD5RKA0cx6/mfCba2q
	dAtFhloRIImtW2D8nmL8zOSxPgaSIMfN/e3h1BqnHx8s0QYG3od7qk2Gteyy+rGwTJjgZd1/mzX
	zointRF6yMx1SCfD87RVUT4tAd/88dCGP6ubMKMFXl4ie97QuLtcdffvlCGBGosm0Rh8zianjzD
	AUcEJ7wfQQcdziEPP4xdaj6BYpVrVttzjTmbp7E8KV5c=
X-Received: by 2002:a05:622a:647:b0:55c:ae0e:fc9d with SMTP id d75a77b69052e-55e38d685famr169775741cf.52.1796671330366;
        Mon, 07 Dec 2026 11:22:10 -0800 (PST)
X-Received: by 2002:a05:622a:647:b0:55c:ae0e:fc9d with SMTP id d75a77b69052e-55e38d685famr169775271cf.52.1796671329734;
        Mon, 07 Dec 2026 11:22:09 -0800 (PST)
Received: from localhost ([142.188.212.246])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3664d9f2sm99504951cf.15.2026.12.07.11.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:22:08 -0800 (PST)
Date: Mon, 7 Dec 2026 14:22:07 -0500
From: Peter Xu <peterx@redhat.com>
To: "Serge Hallyn (AMD)" <sergeh@kernel.org>
Cc: Tony Lindgren <tony.lindgren@linux.intel.com>,
	Kishen Maloor <kishen.maloor@intel.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Artem Bityutskiy <dedekind1@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Fabiano Rosas <farosas@suse.de>, Jon Grimm <Jon.Grimm@amd.com>,
	Pankaj Gupta <pankaj.gupta@amd.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oliver.upton@linux.dev>,
	Steven Price <steven.price@arm.com>,
	Anup Patel <anup@brainfault.org>, Samuel Ortiz <sameo@rivosinc.com>,
	Jakub =?utf-8?B?UsWvxb5pxI1rYQ==?= <jakub.ruzicka@matfyz.cz>,
	=?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>,
	Vishal Annapurve <vannapurve@google.com>,
	Elena Reshetova <elena.reshetova@intel.com>,
	Kai Huang <kai.huang@intel.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Peter Fang <peter.fang@intel.com>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Xiaoyao Li <xiaoyao.li@intel.com>,
	Xu Yilun <yilun.xu@linux.intel.com>, kvm@vger.kernel.org,
	David.Kaplan@amd.com, Mathias.Brossard@arm.com, tycho@kernel.org,
	"Adam, Mahmoud" <Mahmoud.Adam@amd.com>
Subject: Re: TDX migration model
Message-ID: <axcHXzfFlughh-Iw@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <auyZnIfxMnxYD8rT@shallyn-amd>
 <85f899cd277b2188cd4b33f8f21b206fa2ff6f6f.camel@gmail.com>
 <auyx8C67zCnbPpuL@hallyn.com>
 <c77156d1-5a47-4a93-a18b-392081fad3ff@intel.com>
 <avF6DcmdoGeWeRxg@tlindgre-MOBL1>
 <avJGEYIohYUN9l10@shallyn-amd>
 <avKolvbIuZj-aLD-@tlindgre-MOBL1>
 <av8F-DwJnTkSeYsz@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <av8tLIFEpHgluthp@shallyn-amd>
 <av8xlXjzeRvz2Exu@zhexu-thinkpadt14gen5.rmtcaon.csb>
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
In-Reply-To: <av8xlXjzeRvz2Exu@zhexu-thinkpadt14gen5.rmtcaon.csb>

On Thu, Nov 19, 2026 at 12:27:49PM -0500, Peter Xu wrote:
> > Is there a draft repo/branch where we could look at the current state of
> > the 'handshake' feature?
> 
> Nop, I can copy you (if I'm gonna write it..) when sending, current plan is
> before end of the year.
> 
> Hopefully it shouldn't be anything complex. My current expectation is the
> migration thread should own the main iochannel (for bi-directional IOs) for
> a short while because the handshake needs talks back and forth, and it
> should forward the return path channel only until handshake done, then
> it'll become almost outgoing traffic like before (unless there's a postcopy
> afterwards).

RFCv1 now sent on qemu list:

https://lore.kernel.org/all/20261207191644.1521268-1-peterx@redhat.com/

Thanks,

-- 
Peter Xu
