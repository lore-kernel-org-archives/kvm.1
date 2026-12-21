Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878224;
	b=b5CMCWOWwPwcGdnqKzU8nsv51geQuX06f8vMDyUbZIUfBYautFqVcqQPVVzBuIf437gV
	 XiN6TFteY7HrP54zmqsS6L73D1gyGi4Gpx6Aj4E6c7hjytntp/Dk6epm8DMwkrCJFbb8D
	 yOEclG//rR2n4+CTd3buJSxvdOeMv9nd5efxo8cD615vHzquqiIJhWoabGoAW3RQWGqkf
	 0OfKUbNJDWZwvVnTV3HIU1UrwOTIWFRbHXVsaYA0uN2VLKLxoJMXtXop3RgBkF8lv41+H
	 9VRtpckn35BB4Y5sTGbt1HK3VRUz2D9NwKJ3+KTlSSmIvSzMQ/E7KmHFidWJC7r2V6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878224;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=zRtax3kEooNjc58hgMgwh9XgS9nypoQt9UvXPtfrD10=;
	b=J8BDz1UWjkXZospMsrz/7jtfkyBTp0s1wxIlfWqqrSXtm3SZO84zplrMMUNvbri6XA6Z
	 EMZvWbdROPeHno8ZSvH4cziQMErk8IX7ggBOFQXGV1FzEKR3FMzioNEbRSbkHEE2DwTbL
	 SplfClxMmWcMl7HRR01TTAthcPtePl72//szccoVxundOqwsOM7R/xEypgJl9k12dYie7
	 72mWMyC5SwH0C8WSUwVwv3WviTNQNNZYKttGWFnmj9fA0N+XvfKylFiF27DkXZqCx2V90
	 kB4t9NrOac7fuZi/Eql4P3B8moekqrIe3dCTdbKZYStzoy509569lj0KbiauwiY6I5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hhJdyZIG;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9114D6072069
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 18:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9114D6072069
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hhJdyZIG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797878222;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zRtax3kEooNjc58hgMgwh9XgS9nypoQt9UvXPtfrD10=;
	b=hhJdyZIG9VXqH5HTR825iy2Hjo5y9Fq2B2LHJoVYeeAYQK4QIP/Zbca3fQXGpXAP3Fa3Gw
	gVQCOR34gAkpX+2laiBhtfTmbEO7vrJqCPf+AusS9k2CeC593NuWX8VWIdgFrLkKy0UfR7
	/V/M6JRTEQ2QK+jCMdb6M9vlaXoqCZI=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-269-wlMoIKtrO4ODLiABd2irqA-1; Mon,
 21 Dec 2026 18:36:58 +0000
X-MC-Unique: wlMoIKtrO4ODLiABd2irqA-1
X-Mimecast-MFC-AGG-ID: wlMoIKtrO4ODLiABd2irqA_1797878216
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id BB0FE19560A0;
	Mon, 21 Dec 2026 18:36:56 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 14C131801A62;
	Mon, 21 Dec 2026 18:36:54 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
Cc: seanjc@google.com,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	amirmohammadeftekhar@gmail.com
Subject: Re: [PATCH 0/2] KVM: nVMX: Missing VM-Entry checks for the HLT activity state
Date: Mon, 21 Dec 2026 19:36:53 +0100
Message-ID: <20261221183653.204507-1-pbonzini@redhat.com>
In-Reply-To: <20261221160439.2262126-1-amirmohammad.eftekhar@cispa.de>
References: <20261220151450.601605-1-pbonzini@redhat.com> <20261221160439.2262126-1-amirmohammad.eftekhar@cispa.de>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On Mon, 21 Dec 2026 17:04:39 +0100, Amirmohammad Eftekhar wrote:
> Hi Paolo,
>
> Thanks.  A single patch makes sense, and so does moving the tests to
> kvm-unit-tests.  Please go ahead with yours; I'll drop v2.
>
> It overlaps with my v3 "KVM: nVMX: Add the activity-state cross-checks
> VM-entry requires" (the STI/MOV-SS and wait-for-SIPI checks).  Should
> yours replace v3, or should v3 go first with yours on top?  I'm happy to
> rebase or drop v3, whichever is easier for you.

I think I'll do a single patch, it's not large and it's a single section
of the manual.

Paolo

