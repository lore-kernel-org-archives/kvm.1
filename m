Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809786;
	b=1D/Fa9eFZovsur4+ZgDDBF7R30q6n1q1vI+5uhiR8H4EgaIV6FoKwQDivIykH0EwuX2W
	 tNwO43WmIrHlZKw88fKTdeHlpyE0kJxNzCd+L6YI2l+oBTNea7w+71MPb7kNm/FVSaSyn
	 e8D+jzB5AuDG2BtjxAUHl9s9dh9Kj6fGkVqnge3JqoekBVafqmM3MXOW10RFRvkgGBd83
	 S3wo1N3rHe5utK+ImAcF5EKk0/l7gqMvKUAE/MV5DZvNisEJP3nfKOD5Rd+xaZuoThR5T
	 4GnuaYdXuCU5sXknDbVAyapzyG0Sur06Xy1mRu7OCKUPCNTyHnewHr1v+h8zwpRA0zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809786;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=xPcdz7vwPhYvEg+Xlwy6DHFfzHLTVXedz4vQKzaAhro=;
	b=UD79nLTnPGKf2/izHfsBxfPZajaRagsdO6G9BZ/7KOlMXZ9O393n+yADAY3syeNgg37c
	 Gq7QtfspZId7vqqNnAfmtW07YOYRPJ3Up83Lff95eHgoaIsWGXjzFbRYq33AZHA8jiVGx
	 t3RpJB+NJ4eyvobY6yqnyvNpb2pofs8P6J+ewDKa5wbY7+/dK9iEDiwYRnetCcd+5fhTA
	 Lz4QVR9Zm05TG2+UFhDDX8rZ4ksDVoTzZ1AdU25SvDCTRc/BDhk+tWBRNMsIN7RPo5fjm
	 C3qBBfHc1/Q/LPOn8iZrPITTZuxgG4OENPFStU8rB+vUSi5Loz1+H0VyCU7Dqm2bKAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=pS1TEoIb;
	arc=none smtp.remote-ip=54.240.8.61
Received: from a8-61.smtp-out.amazonses.com (a8-61.smtp-out.amazonses.com [54.240.8.61])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C12606A330
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 09:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C12606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=pS1TEoIb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796809785;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=xPcdz7vwPhYvEg+Xlwy6DHFfzHLTVXedz4vQKzaAhro=;
	b=pS1TEoIb2LrGKS7KRSQwuO8q8cW/NhTRxlMZcTK6I5Ebqvuvh2nDt0qFbfsBYjJr
	K80Q1BL7+Z+stcmPROK4YTUjI9VRMu+brI0v1j2m3NXgYq/cDwzmWrdTqerVlIVMuGv
	vuhoGhkMxerAeC+OMbdFXACdsTIP433iLy73rixg=
From: Customer Billing <support@mslogicmx.net>
To: kvm@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8C=E2=80=8D?=
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a358085-6a287df8-096f-4ac2-9b40-71f2f5f6b459-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:49:45 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.61

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8D=E2=80=8B
