Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832627;
	b=DR/QDzA7tKTVTzfltZUn0p1LFl9BYT8LF/Oktn83D7kjZ5DfZBxxBUZX/iX1CR3DfFNB
	 pAIxdP4grPigerZ/8m5mS2RA9gPOT5V9aV+jaR0vzhlK/OMPb4j/X4ZAFiBR3dBr04Hl3
	 lvjk6iaeFoFr+pP3s5+uQ9SQD+CgWQ1T4ugvXNBDcFgNCzpUjeEspW5VGHazPetXyy9nY
	 oAMQBGfP/IsU7RzkHipa6qfP6CHo2XXCZvwFxuvOnbyGaeItNgLNJYDknkbf+L9Qr4QFm
	 TNOUESWGlapzdNjrUcNF4hVAywNPEQd3tkc7Vrao3Xv33Zs7TDfa5iCEPKs/xJvfQAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832627;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Luf5JOHlZfNNHqexhDGaIQB/KAF9ait7WHFisTg7NW4=;
	b=u8i3PFjXxd09lCl5Ytony2HhbiCDea0bAgT1Ysuwy5coGIq2aBPFSeeefH2y7WMIKedm
	 fZIC6GOq9xDFLKqRwhURYycwG6TquzMYbcKlorARxdjd1m1UO0MBpSCk8Qd4KwFTX3ZKp
	 2r+QxujTNcp5wDmGrUN/iQTxvvHvQ+YVfcQLfCrfsoQb7B/lhm0L+780YgO8YONd9AOAH
	 ZzBVBbibSmbaNrIJ5ASJqhxBABljkpsrE8Cv41nJIAhjZ7m2EfJHXyu7iFTIDUHjZUOCw
	 0/If1f8LGEiOYOB7ZyFyXgsAi7fJ4yiWHes06ptKgxGKKqTH2zXB97Uv3Lowsgtwm6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=DNLxVyU9;
	arc=none smtp.remote-ip=109.224.244.106
Received: from mail-244106.protonmail.ch (mail-244106.protonmail.ch [109.224.244.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB8E606A31D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 16:10:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB8E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=DNLxVyU9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1796832623; x=1797091823;
	bh=Luf5JOHlZfNNHqexhDGaIQB/KAF9ait7WHFisTg7NW4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=DNLxVyU97IaAUaNdyFfarNATDCEsab9w2WOwtOWroVQ2jQnKkK1+So7YGAteI+42p
	 5mN+CWyq03fI7IbYOD8NOnggoBVTZ7pDPjrfgJr9/s8QzGLvYRI84kI3L0Y7Lqr006
	 UXmp8l4C5HgKOTSR1ypkHAnYVGBBkjhwpxqwgvygbXIUTGyXEezap8fNFE6vDAydfe
	 SEjluVERFo8exdlGQ/rmCNpnxmw/lDoENoIMArdXKLpVQ3hSfF44aTTKwYZR/N15bw
	 wABB68ZdRwpXkSPhYRQCVrjFaW5oY8hLrV1CQ6V7HdpbayU8lJ4G8cBfPSNYYejDwR
	 ksRiH2J02u+NQ==
X-Pm-Submission-Id: 4jl15Q2ZvHz2ScNr
From: =?UTF-8?q?Dennis=20Reu=C3=9Fwig?= <dennis@reusswig.codes>
To: Panayotis Katsaloulis <panayotis@panayotis.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org,
	Jon Kohler <jon@nutanix.com>,
	=?UTF-8?q?Dennis=20Reu=C3=9Fwig?= <dennis@reusswig.codes>
Subject: Re: nVMX: Windows 11 with nested Hyper-V fails to boot when MBEC is exposed to L1 (7.2)
Date: Wed,  9 Dec 2026 17:10:00 +0100
Message-ID: <20261209161000.113-1-dennis@reusswig.codes>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <227b820546d234e33aa49d40a6a5b293@panayotis.com>
References: <58dcd595e3187d335e103a042d196cb7@panayotis.com> <au0VAbk3tXDy0p0W@google.com> <CABgObfbXhR7i2Xj=sqky3CJbzWeneywqYUAfW4EUqQnhcj4=TQ@mail.gmail.com> <20261204001211.6628-1-dennis@reusswig.codes> <20261206222432.2490-1-dennis@reusswig.codes> <227b820546d234e33aa49d40a6a5b293@panayotis.com>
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

Thanks a lot for testing, and for the Tested-by.

The hv-evmcs=off hang is a good catch. I'm looking into it now and
will try to reproduce it locally. I'll come back to you if I need
traces.

Thanks,
Dennis
