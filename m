Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.4.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815566;
	b=KxtFImy0J8efDlrRU5pmUqnhdCHtcet1+YvBREHBR0g+ua7sgpqnQFqylLIlAmaG/qEe
	 j4/rsgKf3cP7uCR2KWVBulirrn1ygRsZYv+gXL0AwfKlJQQwYZd4Er+mUcblZJYnci1UM
	 11GbAOTvOjacTaF4Ie7UXt33kNKxfBeK7tahqGqknmAlLvs1nZqxGqn/wcke6XI1IMvgg
	 He+6ln9184AO4KzV8JSzBIvyAY3rBhDfR+Tkv36DjgXTUgAyxcX+uFkNBbE27PYOi1UAX
	 g70egCLUl5hyZfg8qpmOiyf4x0kHa0Fr0xbRnFobesrTHnHTN6IEELQbLz3yRy5vKmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815566;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:List-Unsubscribe:
	 List-Unsubscribe-Post:Precedence:From:To:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=3dD1gdtir9HGbjeyDoG1XliazK0baFH+ESCycJCJpv4=;
	b=o4IKuPrrhZjSc2yEszlBWx9SG9vF4Xkoyzjq7ogJANdkQY8wW2+h3YmFnMNT5pI+gyjP
	 VpZc+94rrJ2KIRQtXJNKZlGJ8VgH+GgYH6s1IaCO2Y0sbe1aPRWGm2IbmzAGC23gA9PAj
	 dqHimX4uCAHC2aVV4i1OjhYbxovMKglLByKhagj8EqN6M9K1fck/01Um+rrodVazwLK1L
	 1Z20DUrulNbgcqRgzBfBkpcAmGwS4hHdie/vaNm8UYC4K7QZvbqIyU8r+z3bFquBZOSIW
	 +yJOpSp1ptua902ijC+0Lwog5oua342nKj6g8y0QWiE0uuIGHgItbIGXM6vWzUtg5RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trypeerpush.com;
	spf=pass smtp.mailfrom=mail.trypeerpush.com;
	dkim=pass header.d=trypeerpush.com header.i=@trypeerpush.com header.a=rsa-sha256 header.s=xg4l6lbbbtpmiucrhhg2kazrs7hgb756 header.b=E0wuWspE;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=XAhdZU8K;
	arc=none smtp.remote-ip=54.240.4.15
Received: from a4-15.smtp-out.eu-west-1.amazonses.com (a4-15.smtp-out.eu-west-1.amazonses.com [54.240.4.15])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 481E0606A688
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 11:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 481E0606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=trypeerpush.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.trypeerpush.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=trypeerpush.com header.i=@trypeerpush.com header.a=rsa-sha256 header.s=xg4l6lbbbtpmiucrhhg2kazrs7hgb756 header.b=E0wuWspE;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=XAhdZU8K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=xg4l6lbbbtpmiucrhhg2kazrs7hgb756; d=trypeerpush.com;
	t=1796815564;
	h=List-Unsubscribe:List-Unsubscribe-Post:From:To:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=3dD1gdtir9HGbjeyDoG1XliazK0baFH+ESCycJCJpv4=;
	b=E0wuWspEPbGCROn0HLXi9ZgH+pm6XycBF6+8l3S6lCJbFCeLFKcyZnZUMeRXIDLq
	gjKUyJyPtrpf0L8vfwMZUDcmeZqaEhYYIzajT9urZSO99es39EYcN2p+sVTrESYDUvu
	xfqvv1XCqOtQGrLTzvi7S2YCXY+vAwLxWdRpuq4EkHPus0yWfaIHp0leM79Pe4+tWEO
	iJfbyqjjxMHfwaE6KNqlTwfmkBdGsH7M0P5nCSgXZfY0epBjnc6DiTjZY08YIdwNJCe
	FQp3BV5NEGBDTK4f0LsJC0aiXlWWwFHNpREJkSzP6a32o7nLT/P5p4b9gZEuPC/861w
	tRrl+WAkXg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=shh3fegwg5fppqsuzphvschd53n6ihuv; d=amazonses.com; t=1796815564;
	h=List-Unsubscribe:List-Unsubscribe-Post:From:To:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=3dD1gdtir9HGbjeyDoG1XliazK0baFH+ESCycJCJpv4=;
	b=XAhdZU8KrTzQWobJVaCnzfUPIdemlTRmKwR3mUwVNN3D8qkFOsNfhU0yVOau1c42
	HygPQGD2F80akuPDeSO7oBHavf5dhj7fAxxy9WVTXHDPFTnnc3sUiP1UJgxPEp9OFbh
	xcflnI0orUuBvfTbLVKndvgaBvFMSMAVSXlXffbc=
List-Unsubscribe-Post: List-Unsubscribe=One-Click
Precedence: bulk
From: Ivan from PeerPush <ip@trypeerpush.com>
To: kvm@vger.kernel.org
Subject: =?UTF-8?Q?GitHub_Zeitgeist_=C2=B7_Your_Year_in_Cod?=
 =?UTF-8?Q?e_and_PeerPush?=
Message-ID: <010201a25a8dafea-be117a7d-2cb5-440d-86d9-17ae0aed7622-000000@eu-west-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Wed, 9 Dec 2026 11:26:04 +0000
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
X-SES-Outgoing: 2026.12.09-54.240.4.15

Hi,

I found GitHub Zeitgeist =C2=B7 Your Year in Code on Peerlist and =
think it could be a good match for PeerPush.

PeerPush helps your product =
get read and recommended by AI assistants, shows up in search, and gets =
found by builders who like to try new tools. Last 30 days: 17.1M AI reads =
and visitors from 173 countries.

Here's a link with GitHub Zeitgeist =
=C2=B7 Your Year in Code already filled in. PeerPush writes the listing for=
 you, so it only takes a couple of minutes:

https://peerpush.com/submit?=
url=3Dgithubzg.com

Cheers,
Ivan
PeerPush

If this isn't relevant, just =
reply "no" and I won't email you again.
