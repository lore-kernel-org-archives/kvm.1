Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329837;
	b=MBoXaRn1fIrLItEj6WjFnI1zExPW1ZqsaRj4AwfMP/BOX5AuaAwaPouJYMQHGTB2XdNN
	 S0cdDNfOGtFde8YM2RsT2OuQGEr1LxbocxDSYjeaDdmBWsamgZQsiPu52mh3JHpJPYQiB
	 gftoEb7jXqt+5D7qFxvwmFQtF9rr7PlnYCN1MiufOEIvfFzsNhCOgmZUxdxXvaZ3N3aJe
	 azACCveYDe4WU5XsrFMmEyg3d/z4N5delWuCs1PIZxUFUqjdLoeLfdIJUrw8mFs4YS7aW
	 Fx83OlQ6hI6JgzJ1/iuCORV/U5TZrSXUR7FRlVwdsaB5rdgwzHNMb9NJXyL6X9qioig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329837;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=fb4GNtC4JfL7niIFD+hTeO0FQbBrtJD1QPXYObM3Y1Q=;
	b=vkVrCh6E4D6oABquSlfm2fTUiZAaLMCHsP3LLFYE4cjyz/UPVTgz2BOG02xg8Nqmmi0u
	 FR/nP8+eP6O0mvk3rqFUIhwFzntGJfPObTQQCwUeBAtzx8qTagiFzcIjMzBEPIS6HJ3Dc
	 g9aFBUPXxFe973OG3GNRivEscAbcxjIrCWnFt02zWacQpYSxbacdnc+VzjAU8+7UuHtPi
	 4DT9KsV76CYZnwLwan+tGQ++Issdz9iuKla9YSUPFzXrIkHWbcfDN0kXLCWwkLfS6TxdI
	 GZdqnjcVf8L2p0cswykWozpRJWOPh3l9a/zuhlOtWsRiA9YHNJZn4sn27q3OZzAw4DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L3t8bRrO;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A0E606A31F
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 10:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A0E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L3t8bRrO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797329835;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fb4GNtC4JfL7niIFD+hTeO0FQbBrtJD1QPXYObM3Y1Q=;
	b=L3t8bRrOu/HgWBoQGRymN8d+XGcMAwdnY6cTQn8THzXMtc1GUsCqf1vTdt1/4QzVvt2dx5
	QFumxDL1tJ57DCrEfJdXQ5wsWAvIUudoQdO0mLJg+gFiGrnLlS9aTwdMw3XO3cH88VtPVO
	6mhN/Jjo+TruyBdjLgYZpOIbJhbQqMY=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-455-j5TjeOEuPDqNxqWb6fsfmA-1; Tue,
 15 Dec 2026 10:17:11 +0000
X-MC-Unique: j5TjeOEuPDqNxqWb6fsfmA-1
X-Mimecast-MFC-AGG-ID: j5TjeOEuPDqNxqWb6fsfmA_1797329830
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id BECC819560A7;
	Tue, 15 Dec 2026 10:17:09 +0000 (UTC)
Received: from nucbdw.ghoffman.csb.home.kraxel.org (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 40D8D3000F09;
	Tue, 15 Dec 2026 10:17:09 +0000 (UTC)
Received: by nucbdw.ghoffman.csb.home.kraxel.org (Postfix, from userid 11758)
	id 10CCB40784DB; Tue, 15 Dec 2026 11:17:05 +0100 (CET)
Date: Tue, 15 Dec 2026 11:17:05 +0100
From: Gerd Hoffmann <kraxel@redhat.com>
To: Ani Sinha <anisinha@redhat.com>
Cc: Michael Roth <michael.roth@amd.com>, 
	qemu-devel <qemu-devel@nongnu.org>, qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>, 
	Marcelo Tosatti <mtosatti@redhat.com>, Zhao Liu <zhao1.liu@intel.com>, kvm@vger.kernel.org
Subject: Re: [PATCH v2] i386/sev: Fix AP launch measurement across
 confidential reset
Message-ID: <ayES3IJ9X3nnXGtn@nucbdw.ghoffman.csb.home.kraxel.org>
References: <20261208184129.24960-2-michael.roth@amd.com>
 <18FD7FAC-AC26-4118-AA2E-AE32B7DA96CA@redhat.com>
 <3s5i27z5pr2loimoesm4lsujb3wpcezl263gb64lcilg7zey4q@4vlaze3qrqqf>
 <73E70792-63F3-494D-A41C-F7F453DB92D6@redhat.com>
 <a374aurlqqfuek575f2xdymkqlokdknazef3inl4gdo5qb4w3z@vkhnqaw2biyq>
 <b6bc16ba-efff-354f-544b-3b5df9cbc0a3@redhat.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b6bc16ba-efff-354f-544b-3b5df9cbc0a3@redhat.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

  Hi,

> I have tested the above for TDX. It does not break guest init or reset.
> I have also asked Gerd to test this for his test case with IGVM and check
> if it still fixed the issue he reported to me. I think we will.

Yes, it does.

Tested-by: Gerd Hoffmann <kraxel@redhat.com>

> We should test that for TDX both with IGVM and without, the above patch
> would fix everything and we can drop the patch I sent earlier. If it does,
> it should simplify everything.

TDX does not allow to set the initial CPU state, so it should be
completely unaffected by all this.

take care,
  Gerd

