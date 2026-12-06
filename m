Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595883;
	b=ld6fEFUfAJJFPV12KOGOAH/ow3Y04WNz2EYm3EQQN/2GbuvtHOYzEYVTGKpVVGI2gTeL
	 LO9s5UQ/DWn3Nvlzr96XDtwrsdVbqF/ECo4ftQkREMfqHirN/twzoWVTRR8aC2aUtvxPl
	 sgOybRbch8G7zsqvxa3twJowtfPXLQKvXhsIsluxRYohqKdeNvlrC2SBAiz0XTja8+Lvr
	 wOtzaSL06XMX77pjcv0n9PRs2lHFmR/hMkuOW8WCA+9AKM8AdkszjQqz5fWL0SXSOBgvq
	 wVrD9MdPXm7V5ECq6nnuxqz9+JdD4xdHychfJsLGPuXQ/oABLT95IJpUdgtc/nsEvrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595883;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=kfwxGXrFsib5Mq/poiqQl2q03axeORd4Asnh8Q5uv3E=;
	b=2mU1elUTIjpbPoaZDmgbPeVCUuxcvlqNUq7+6xGCePkFP9EiHvKxVBwDnVWBdPGFq+YD
	 x0mk7SlkSbtIMnaI/a18jJcLZsYN8yp8Z12NRZD0HB3MQ0dS+K3z+C82K1qQZ57j1MMyS
	 /7CYs4XASg/SDPYEkTIcDjdemHOWaAJOS9CkbWNazMv23IVOuhysnjibYR0eNVZ8gquu/
	 nh0N3DsaHl+xYu0olWrgMXyHXVszf46LBaTeLoqxRyLDJC6MIMbrqAPGWpn4ooA2jwTv7
	 /KxyAGnNMwgL4terOM8gprnFzNR4a+YTBx41FThVDW66V7elLBy9tQRRWFz1rdtfBZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=smhFAF3x;
	arc=none smtp.remote-ip=109.224.244.106
Received: from mail-244106.protonmail.ch (mail-244106.protonmail.ch [109.224.244.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F299C606A31F
	for <kvm@vger.kernel.org>; Sun,  6 Dec 2026 22:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F299C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=smhFAF3x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1796595881; x=1796855081;
	bh=kfwxGXrFsib5Mq/poiqQl2q03axeORd4Asnh8Q5uv3E=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=smhFAF3xx0FyT4BIJoSHQFBtJoWv2Ku/7a2OUxRA0jDiDnQID0rz6IqU3QaJwrCQB
	 kKc2owQGr9u+JHEk3ZiKlvfNwKTORHnHERUohXXLmG7701Cn14/2iNCw2t5nEn+91V
	 YH/Bq6YWwl/TL90DYo7yy7ViZI6AEvMSVwekZTxcI8nRXmKEMIiBMkhYSIfF67rDfb
	 DT7V8tN9PDqkU0Ye/kaKOjK1BJna+5rY7BTEumLb/yU0PxEiMY47jHIMgcrgSX15QQ
	 JP65Z3U0TwkkFnfF56DebwQYTH40o3HJMgd2nHnCeXhkoKRvOJb8YuMpqos5cg7SaQ
	 yLANMIv38fNUQ==
X-Pm-Submission-Id: 4jjKXk1jyqz1DFF2
From: =?UTF-8?q?Dennis=20Reu=C3=9Fwig?= <dennis@reusswig.codes>
To: Panayotis Katsaloulis <panayotis@panayotis.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org,
	Jon Kohler <jon@nutanix.com>,
	=?UTF-8?q?Dennis=20Reu=C3=9Fwig?= <dennis@reusswig.codes>
Subject: Re: nVMX: Windows 11 with nested Hyper-V fails to boot when MBEC is exposed to L1 (7.2)
Date: Sun,  6 Dec 2026 23:24:32 +0100
Message-ID: <20261206222432.2490-1-dennis@reusswig.codes>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204001211.6628-1-dennis@reusswig.codes>
References: <58dcd595e3187d335e103a042d196cb7@panayotis.com> <au0VAbk3tXDy0p0W@google.com> <CABgObfbXhR7i2Xj=sqky3CJbzWeneywqYUAfW4EUqQnhcj4=TQ@mail.gmail.com> <20261204001211.6628-1-dennis@reusswig.codes>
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
Content-Transfer-Encoding: 8bit

Hi Panayotis,

v2 is out:
https://lore.kernel.org/r/20261206-nested-sss-v2-0-851d1ce6f418@reusswig.codes

It fixes issues Sashiko found in v1; please test v2 together with the
QEMU patch:
https://lore.kernel.org/r/20261204-vmx-ept-sss-v1-1-5059141bd197@reusswig.codes

  b4 shazam 20261206-nested-sss-v2-0-851d1ce6f418@reusswig.codes

Thanks,
Dennis
