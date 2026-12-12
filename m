Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.4.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089238;
	b=Jdu1eDTFm8XKPG7Caiit+47X6UluLOxbyLKwLkfqzcphd+aknN5K+ouI5wmAoAwpfOyE
	 hRRclYPXgY5YyZVWADPs0I30lZeRzKiOMplE22ABSWh5K32QPNIjMMFBF1weASpAMb1+5
	 sJ6ia1HfyKRgrZ+P/EF/2X0BZm+mjM7rqxJ5qn7VV0UwerUOrWEOgI5BIiohebXrX2m3C
	 nKxDGGPeMtPuaPfi6fifiQz9zm1OfymEKzLbDxPtmQI2sVukccsIQGRpDcOqzjMiLQU3f
	 SwX3jfVnJWHX48VR5KYJ9uQabPkZxlHrCYdZmyGJE71HTYXlgAiik9IByzO5/r7uvrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089238;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:List-Unsubscribe:
	 List-Unsubscribe-Post:Precedence:In-Reply-To:References:From:To:
	 Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=Jo1eztXbzeDlP5ycRu5Sx3iB0VMwvPa3CFPELWeOcqs=;
	b=OKclqIch2sz4DTI3vwXdSEzdCHpP/6LXcMbd+fc36iBofePIlvB69farNjeePr1LdOo0
	 oxOaCr06wMkj7AYqYyZoBofqCCACJ2N0qv5S/oNeaU1LMSAQVraqsUqOo6eQHu/1pnzTR
	 vTBrnrONiIyUtWvCcmRrKCS+rXTxepV8f9p0C77xGGqDMAwONfnzVqnbDy+8nwJ3ZyqIQ
	 BBpNVF8RCTQCWHn8qq+Zeki0+K+oByzUQ3h5DuM9OernGs5kDD7tMjtlsBPp3UR++IwXW
	 5C+qxFxbZosyvDtOVZcik7JzZ6zbKDX42KSw12gVTjq1XBpIct1V6NBFY2ka7WXoUgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trypeerpush.com;
	spf=pass smtp.mailfrom=mail.trypeerpush.com;
	dkim=pass header.d=trypeerpush.com header.i=@trypeerpush.com header.a=rsa-sha256 header.s=xg4l6lbbbtpmiucrhhg2kazrs7hgb756 header.b=DKWuya6c;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=kFhrkuwQ;
	arc=none smtp.remote-ip=54.240.4.6
Received: from a4-6.smtp-out.eu-west-1.amazonses.com (a4-6.smtp-out.eu-west-1.amazonses.com [54.240.4.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8BC1606A31D
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 15:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8BC1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=trypeerpush.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.trypeerpush.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=trypeerpush.com header.i=@trypeerpush.com header.a=rsa-sha256 header.s=xg4l6lbbbtpmiucrhhg2kazrs7hgb756 header.b=DKWuya6c;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=kFhrkuwQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=xg4l6lbbbtpmiucrhhg2kazrs7hgb756; d=trypeerpush.com;
	t=1797089236;
	h=List-Unsubscribe:List-Unsubscribe-Post:In-Reply-To:References:From:To:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=Jo1eztXbzeDlP5ycRu5Sx3iB0VMwvPa3CFPELWeOcqs=;
	b=DKWuya6cur0vDomvXfF78GxqClq+lcYmF3kqKQuypov8X4KF6wYJoEjVrK4XLYdr
	OG04GcJOzQVKNeRCybDAMhaDGPnDRwm/YVK01W3bXpW1VfZPv5adcg/0K6oiqRNYZNU
	SQUs7CVhOXIUalHtsI0v5yGdTa7epNQCjrMaGjFYx2qF67usDKEDR1sR24C8IGL/25V
	MF8BWiwoVX1KiPlpx6/ksH3/tEYz9HiDb0yMZRskRmLuRmZLRv+2WnqdOk+FjcxN/P9
	mKOzKTMYW/lDCsK7k677eNqCeZDMB/U8d0nEXUAlSpaeHUeXGrwEXwtyWrpiworkyCo
	jsrw5P2UTA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=shh3fegwg5fppqsuzphvschd53n6ihuv; d=amazonses.com; t=1797089236;
	h=List-Unsubscribe:List-Unsubscribe-Post:In-Reply-To:References:From:To:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=Jo1eztXbzeDlP5ycRu5Sx3iB0VMwvPa3CFPELWeOcqs=;
	b=kFhrkuwQWNOFH5fhlOQgcMiBvaXkjWYIZEw1YpZgr2c5uc/JFQrKfFeM4CbWvkO/
	ovL5B7YMslFNqAhZHakM5lRUL5Ej8PeWSXIkvFElbK3y98Ja50YcG3k+ZlG5deiBtrf
	/eMwp9gFkajCYwCLAC9e7/yPXB2J0icK3VWr+ArQ=
List-Unsubscribe-Post: List-Unsubscribe=One-Click
Precedence: bulk
In-Reply-To:
 <010201a25a8dafea-be117a7d-2cb5-440d-86d9-17ae0aed7622-000000@eu-west-1.amazonses.com>
References:
 <010201a25a8dafea-be117a7d-2cb5-440d-86d9-17ae0aed7622-000000@eu-west-1.amazonses.com>
From: Ivan from PeerPush <ip@trypeerpush.com>
To: kvm@vger.kernel.org
Subject: =?UTF-8?Q?Re=3A_GitHub_Zeitgeist_=C2=B7_Your_Year_?=
 =?UTF-8?Q?in_Code_and_PeerPush?=
Message-ID: <010201a26add954b-6bb6d4ff-9c4e-484c-a67d-0f6b827b2164-000000@eu-west-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Sat, 12 Dec 2026 15:27:16 +0000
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
Feedback-ID: ::1.eu-west-1.mgdL239RSIRicQ+ikPJyCjHMMsTGbLD5xTW4fzwrxRo=:AmazonSES
X-SES-Outgoing: 2026.12.12-54.240.4.6

Hi,

Bumping this in case it got lost. This link opens PeerPush and drafts =
the GitHub Zeitgeist =C2=B7 Your Year in Code listing from your site, so =
you only need to review it:

https://peerpush.com/submit?url=3Dgithubzg.com

Once it's live, AI assistants can read GitHub Zeitgeist =C2=B7 Your Year =
in Code and recommend it when people ask for tools like it. In the last 30 =
days they read products on PeerPush 16.9M times.

This is my last note on =
it.

Cheers,
Ivan
PeerPush

If this isn't relevant, just reply "no" and I =
won't email you again.
