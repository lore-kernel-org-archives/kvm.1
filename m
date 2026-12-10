Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892544;
	b=ghLFcisWJlCvv90GBKw0eEHjqhIxnqnX26bGg/S9EBGZYPQm1qeUaPmrMco03sSacVw8
	 q+i9yCuMCT0K78h0Hq13WbUIY9qERoV/CJnPfRQ8OQuMw3qUqrMYae8TqLNm6q5t0sdBL
	 VxNmt9rehJM15rVNL86A1FBuBpN/vAk+Me8mSlckTCJr4oM51PUldhRqEH987VYwm21rt
	 ZRCKNzaTpgKEOqs6fSw6WFu2L8NbSBhMaLr6Wf+cp1Es6qg0ZUc/W2aAm1eQZSHWkddRx
	 BzUxxt1WVroJdLltc7YD4aq7PrcaCZCpwkFomh/Ej59O0OXucz84myJ1geO3etLk86g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892544;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=J1oLqWb2Eqp3jHZctcHtlMGK5GxoTP6mmo2iVfrX04Y=;
	b=ti1kfZvfZV+19ezYvRnDg5iMia4EZ91+bUZvHtjSjG2LcmGS/7i4SV0iPWJUCIEJ0/NE
	 Nutov1qFGTIm3gkcIH98wHYtYXqdQ+IOtZBsFuxNbrth/tK192yToKo1znYuN8y+7Ek3X
	 PsweUcdeLWOz7BWdgcECaan1NYCJ1/csvnqYMMdzPdQ5O/p37orcyaOF6KPWhyaJ01yqx
	 HHS1T8FjynhBPj0FKHao/xMzdF2S2P7JiPzl17MX7v4fXRiV12MHlNm9f7mHcEsvgG4oQ
	 z2BVoJM6iFh49eSjXIPci5+y3pcgJOGL4OFgVcEYFYa/yjFTp/krqzAQ5bMq7PwFokA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=xRGjHzZ8;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=SpsGlEPj;
	arc=none smtp.remote-ip=23.251.234.1
Received: from e234-1.smtp-out.ap-northeast-1.amazonses.com (e234-1.smtp-out.ap-northeast-1.amazonses.com [23.251.234.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270F0606A327
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 08:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 270F0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=xRGjHzZ8;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=SpsGlEPj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796892543;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=J1oLqWb2Eqp3jHZctcHtlMGK5GxoTP6mmo2iVfrX04Y=;
	b=xRGjHzZ83oTvIrjBWd15nXx5fjhbbO8MznTY0Iz/RmZTsXA1vPCJQgpWMTt8bO1+
	PoC6tX3DJlKtZnAUbWBko8mg5SIjgUkQMkepZOXJsw7TPcD5wu0KFU/I6GH/butxyVF
	DjW/2FT4xG3LzXwr4qnWKKXCZETuB/uH/Gkny9WMm2zyLYXJdTmwsF2FBYTGP8voiLe
	gDIopJePZuhf1qN7YAk3sFTPCZysSTNkqNAfCIkmK84+FloBUw8UEMgQn0z5rGGekHx
	mbR9melPlT3uPFZfi8yOMsa/hephXbumByj67IMJi33enNOrAfPlaNBWfv9WSBKbuZ2
	wdn0KVwaAQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796892543;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=J1oLqWb2Eqp3jHZctcHtlMGK5GxoTP6mmo2iVfrX04Y=;
	b=SpsGlEPjYRKSwzaIswphDKmXDCwXEr02hweNw1LbE/knQsXaUnSKjMxytXb5TzsX
	xXaXdHgg81vm8ruvK+vzNXrtvKLsm67zkzYiuwXdzvfxQG6CvM/sqk31TWU73gY/N4W
	nQSbyGUpxeCFgniln9qEHIy9VqGpApf6Btsvor1s=
From: Customer Care <care@chinamailservice.com>
To: kvm@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8B=E2=80=8D?=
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
Message-ID: <010601a25f24479b-ad782629-22ce-4015-b529-a8f1718f7e44-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 08:49:02 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.1

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8D=E2=80=8D
