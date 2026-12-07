Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.244.238.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680258;
	b=QNMobmgwScz6RdMjBN96YeQPzh//k5CPw2Jug91LvH+nFvfrz4ZRUSB+THPEV0NeKJbL
	 yUQCtNGSBH71lNUK30fwlBPz//2J1MQEkXHE65HajTTOiR7fKn2iFlcLAO7W6P/14VrlM
	 2i20Zv/9yz1kPpQ5rN3i0JbH/Y4FQN16FY+4LmCbVs2YDToaupNUnoma4zYxx1K/MApwo
	 p527WpOO/ttroy19JT8vlH2PylGbsHEOn4dYkkd61Q86f1g1Juc1qAnhhegNhJqWT4rum
	 TMRTl3I8qI7S8TTmbcZ3gsT7Fwo2TRl7VYnDDLwKRvR1wpGara96Vcr96u5gxMic1Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680258;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:MIME-Version:Date:From:To:
	 Cc:Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding;
	bh=0fmXSXhX/aXCb0Wu8VUGHYf2cn8qA7HegU3Qi4gD7Ok=;
	b=BGImjnA5KYKlugCo2Ew4qR4AW9u46G2JN9ABinMq//ZjfO4i9rzvr3em1a3xvGabO6Kw
	 GGVUTXUoWwp3JewV22VPE7hzv1TkaajQG8XifWr73puCLOBVqQjUalRZhkf81Hb4JBVKE
	 CY4WVY09/fbYc8xnd6PYiYFkBJVoJvM01zYqpBb+B5XdkoI1djuz0rq41I3T0KZyRiuRZ
	 oFk0mrEs4CvOubwhJycbslWUQcQIHgO/k1GSpKVt+0ikuMRVPWJhyhFEopow80W+q9730
	 O1sclUzbnrlSuaclol2ohirZgCYb8EcDJIQSarMRihG4KhvolCgMlJ/zMylIAYxxFjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=panayotis.com;
	spf=pass smtp.mailfrom=panayotis.com;
	dkim=pass header.d=panayotis.com header.i=@panayotis.com header.a=ed25519-sha256 header.s=202512e header.b="x3kkDfU/";
	dkim=pass header.d=panayotis.com header.i=@panayotis.com header.a=rsa-sha256 header.s=202512r header.b=RhYmFNpC;
	arc=none smtp.remote-ip=207.244.238.246
Received: from yot.is (yot.is [207.244.238.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 531C8606A31C
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 21:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 531C8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=panayotis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=panayotis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=panayotis.com header.i=@panayotis.com header.a=ed25519-sha256 header.s=202512e header.b=x3kkDfU/;
	dkim=pass (2048-bit key, unprotected) header.d=panayotis.com header.i=@panayotis.com header.a=rsa-sha256 header.s=202512r header.b=RhYmFNpC
DKIM-Signature: v=1; a=ed25519-sha256; s=202512e; d=panayotis.com; c=relaxed/relaxed; r=y;
	h=Message-ID:Subject:To:From:Date; t=1796680248; bh=0fmXSXhX/aXCb0Wu8VUGHYf
	2cn8qA7HegU3Qi4gD7Ok=; b=x3kkDfU/mekmc1jaLqxEvRVSx1Tr67AMVtucSudCgN50MF6cCw
	EOapfOJ6hj8d2+kIA0BQG+YfHHQ23EVsmbCg==;
DKIM-Signature: v=1; a=rsa-sha256; s=202512r; d=panayotis.com; c=relaxed/relaxed; r=y;
	h=Message-ID:Subject:To:From:Date; t=1796680248; bh=0fmXSXhX/aXCb0Wu8VUGHYf
	2cn8qA7HegU3Qi4gD7Ok=; b=RhYmFNpCJpQqnrhs+HMBHH57YxL1QkHagyGdLuxFF4AcfzmHdp
	7WAOpIGEsSGLiZ8xYhqRUwkwwojUV2j1ToUbYE9A0M2k1qWhROWPctHcVEVVjSKAw8hVmhdbS+4
	BwvARFajflGamRA+bb3nKxyiRRHv/vT1rCDfouN5/68c+dQKoYDPhBtzDLNx2baZgoLJVVNPRYT
	+jffULWOZL4PSdy5ZU4u36DaWvUiK92iATqcQG8L0q4mBQ3RcV3lNFIdP+X0BnxwxL4LxgE9+sD
	0zCTZUH0tFnVT+g1dFumIIdCgoBtRCqt555lNDiAoKoGCW4E4jZ1cU7ZZsOliNkOUzA==;
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 23:50:48 +0200
From: Panayotis <panayotis@panayotis.com>
To: =?UTF-8?Q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson
 <seanjc@google.com>, kvm@vger.kernel.org, Jon Kohler <jon@nutanix.com>
Subject: Re: nVMX: Windows 11 with nested Hyper-V fails to boot when MBEC is
 exposed to L1 (7.2)
In-Reply-To: <20261206222432.2490-1-dennis@reusswig.codes>
References: <58dcd595e3187d335e103a042d196cb7@panayotis.com>
 <au0VAbk3tXDy0p0W@google.com>
 <CABgObfbXhR7i2Xj=sqky3CJbzWeneywqYUAfW4EUqQnhcj4=TQ@mail.gmail.com>
 <20261204001211.6628-1-dennis@reusswig.codes>
 <20261206222432.2490-1-dennis@reusswig.codes>
Message-ID: <227b820546d234e33aa49d40a6a5b293@panayotis.com>
X-Sender: panayotis@panayotis.com
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 8bit

Hi Dennis,

(Resending as plain text, the previous mail had an HTML part and
did not reach the list.)

Tested v2 on kvm-x86/next + the QEMU patch, Windows 11 with VBS + HVCI:

- hv-evmcs on: boots, VBS and HVCI running.
- hv-evmcs off: still hangs. It boots with vmx-mbec=off, so it might
   still be MBEC related.
- KVM selftests (mbec, sss, cet_caps) all pass; cet_caps failed on 
7.3.4.

I can send traces of the hang if useful.

For the hv-evmcs "on" case:
Tested-by: Panayotis Katsaloulis <panayotis@panayotis.com>

Thanks,
Panayotis


Στις 2026-12-07 00:24, Dennis Reußwig έγραψε:
> Hi Panayotis,
> 
> v2 is out:
> https://lore.kernel.org/r/20261206-nested-sss-v2-0-851d1ce6f418@reusswig.codes
> 
> It fixes issues Sashiko found in v1; please test v2 together with the
> QEMU patch:
> https://lore.kernel.org/r/20261204-vmx-ept-sss-v1-1-5059141bd197@reusswig.codes
> 
>   b4 shazam 20261206-nested-sss-v2-0-851d1ce6f418@reusswig.codes
> 
> Thanks,
> Dennis
