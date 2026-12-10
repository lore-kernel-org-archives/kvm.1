Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941957;
	b=S9Haz3qeQubBEsuYwYQPgWJ95mRwQPDQK2tyIVBPAK3l6QbXcOdoN8sKKhUOfsrKNS0H
	 BFrWg6y7Nf9iUU4BqAUw1V5F+FS/LU14CAoB9k1rX8TQLdszGrun6+SSwF/SsGB/9lgCE
	 E6SMkqxH+NDDnbh4IYBku1/A3QG00fOWOLUYbpyDyNNiYNMygRUK+A0C0/kDgKp6MX7Ca
	 lQjO4fXQPm1Sf2T6rhyfHvJXflv/7N8sLLMlW8gw3GJlUZRAxOjKtyFgfDIFyobXfbzU2
	 uwOlCAI0gqdCmI7C4w0PtML2ejzE3DQrfUccBh/C+gOVY2ySWuLm3LrAj1Ei9noxrRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941957;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zZU4PMxDOxnmJiyRsBEgd3cffdEK8Xpdil8ai3/ENO8=;
	b=aMOpf+lxErrvQ6T8OvkFV2iJT7rZ7fth4U5wEuU83tIaC1j+aR36yYtU+N8oBwJlpIVG
	 TIapLibpGglDmNzTTUlPYIMHJ89dDUEPtb0UgIFM6jgf2zk7+s+jJ4PFJbGdnI/BZ7m9g
	 yVpPLqpmc6C2r+grVwNdZSgli70SqryRZalJLa+lHXeCyMZ5v4ZOzag9IqK13HndDkxLB
	 XEDfisbpAsnbQrT+TBknb6rViXa0gCfWQzBV0+GWXmWAzPyf+9q5hvxN8SSlVme+ytfvZ
	 GifQC0OgnlBRyOHULm4liEa5jxrLQW3NLkuLzM/ySowrt4qLdpMGAKhEOSkl18xHSTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=dSt34k0g;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lJaCQXgy;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 377AD606A33F
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 22:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 377AD606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=dSt34k0g;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lJaCQXgy
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 890B5EC1545
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 17:32:36 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Thu, 10 Dec 2026 17:32:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796941956;
	 x=1797028356; bh=zZU4PMxDOxnmJiyRsBEgd3cffdEK8Xpdil8ai3/ENO8=; b=
	dSt34k0g5fXtMLx+MdZAzAGiBBew3QOkB77gJLDyNAsIAisO2zQgr/4o4CXzHHwt
	oj4Fu1qjtz1+Qo5I+oZL2T+m3fybYnAockb08s5ujQA+Xcp404K9kc6NJmcgl5BM
	HhqQam/govS1AkNPOuX9CC2WJJZvPad4gOWIy7gdKgufWMMP/nDIPmWZItMA5CwL
	BPIAdGPl9Af+ai7Hr6Ahls99b0Vu0Uridd+zxg/T9JEo6WT4DDzxBplvTdcKr+T2
	LXEbV9mcpaTCkbMb5kwrUT+3BqtsxBx3hD4nVpM8dbUgDvjW50eUricK8vHYLrse
	mSDAY9z7jaGAqQ0YF60GRA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796941956; x=
	1797028356; bh=zZU4PMxDOxnmJiyRsBEgd3cffdEK8Xpdil8ai3/ENO8=; b=l
	JaCQXgyL1jNceH+R0AZVLFShSRQ754FUYmq52Kx6a2+GYjQ1CF1+43wrm33SHE2w
	DI5htCid3Ynwg2Zy9veLIKbAEij2qnfEOlTJ1/lCl/IUxs/9LYSopWH1nku1Bti/
	8JPR9bycP8zD0bM6tUGL8acczlHDdCt589OYa8n5cf6N88haHq8Ku9JV7wPDf+aZ
	Alubwh5w95x9ygCpbAc9eop5MRtNd9bOFnVjOJQUFxhv8tPNCNZn66tTfa6ee6F5
	o/fZDgIYYMSuW7P2IKWPeLVnyZ96vu07kjRb3kX0geaxKlUEPNgKaEPkYqoTTe9Z
	bvKk8hwjcxPzxXkOxjZ7g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796941956; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGt2bUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:YgYgFTJRd1Nk+dvLgxHrY122iJTwMnRKfqsXmOIx1mILqGx
	LAkoKL000ZYTXZGJ91jlV6qCzAvMVTQSxo/GOI9hx0oWeSqHuppByPJ8DW9yhZv3
	K/eyajXpsafVGStlSfrEiTywXx1o4hK+D9uti8WXMfWr4occ2mCWkQa1C3fvmnZD
	JFB+/aYsYHOo6sgo+IK1SHbxaG7UlVTpBu+sIkC5DOQk2s0hYnBvNuyPVTfXmdgK
	IT2K1TYYgyvPMM1E2prUK3vsXcVWZl2c2QLZTxS9/SSXd+Y2IWRu1LI8q3cU+zcj
	7zv6GrxIx3m3/6NstUS5GMBLPWrxo2yop3XfHZQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ebyTfA3Ve6dfvlszskOfx8845fOvQvvYSvr79um6MDQ=:TbNvIEtKFpxbor08SftNulEbcFo46rKYntU123XU4Q0=;
X-ME-Sender: <xms:hCgbazDjS0JwElWArASlFqLjdE9Kyd9vIO4YLi7YZLd6l-k0wlTi2w>
    <xme:hCgba6NJXAfve8FP7VT2a-r9ou3KQPjKLB4R19DfRVnh8ec0EntSmO43gnNpjccin
    rKfwGG2B-f33pc3Oah2F-hf7WMojXAH_3q0xkoPBMqg2ryrbqO3YiE>
X-ME-Received: <xmr:hCgba8ygbJBL9jmTk_3AYwso8suDKGqpjeSGKlTSDPh1BZ88q9pPWDt7zUyiEQ>
X-ME-Proxy-Cause: dmFkZTESJvp7csjXZ2XS7QUmkYYBJgyLgAKSmLsjQmJ7f6P1nE49sr/hrTJ2J0ou/QrzQg
    XSXY+rygDZ2yS57YkEXlncudnkzy6QsUABJ6kH6IHG7dfxWFfI4bctLPFD3iZhukBe16aH
    7Pr9DXWB9+ZXqqEJW+lnKM64DDby4y0PU/UIIRdG2/NaIpZ5tDVHb2a3/IkFY7sZhWBm7V
    Top5j06fHbFvdhgb4hhohgT+8ahCLOWIXaRYtSjsYTvuUOpNHp9iEU/H/mL6slqtFztQMr
    y/PiBYRtu94Z5KdR7Su1i+k3ACz+TQ5U4kg8RFgVvqTkMPXWFakHY+wBqxYAFN0bNwiyiX
    qqqq3A0WR2bgAV4T6shk40ZJKnb01h1osHE2vXzVKY948oMUOJczNLIH+wFlumB6JTBKZV
    iSDPcahPtPuqsxji/CfXmPWPtbIWZJYIT8sZKNAwHzlpzZ6FG6VYHhLQWx6mc87JNHbGTy
    nvURby/2K7WzFylhtRSoLYlspI3EyyhebodrEHSRgp+FjUOxY2TwM2hGHBxvI/QyY3wnp1
    2AwPtGaPH0G6UYvZXtSDpCloRj36EzCmQdw0pp3IjIH9S8rWLH5+E+jUm/DSHp+9jBWMht
    zpIOnY02dwYiJRBpgpLzuQOxXW3fam5O9CUlXPVjCVnrn/mGydMwUTB8XDTg
X-ME-Proxy: <xmx:hCgba6UeFY1XvWmEi-yZZtCMShCpbdImZLYooo7S4oHKorR6GqBABA>
    <xmx:hCgba-OlfNVD0-HHMeviVKK27lYJolyKb-_Mz_I2Nx-PhUhE28YSfQ>
    <xmx:hCgba8COyTiEulUc5A3xHhg7-TdWxiiAQ5-srpcBdcHNTmtVW3SiwQ>
    <xmx:hCgba7cFn_BBOEwWTZhveZAiRtd9Tpwt6o4kV8L9rGk9BPHvS2NTUw>
    <xmx:hCgba4gPzbFOiDSRnJkReH8tDrHyewFrDGlX6EqwRTxORR78oheWisF0>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 17:32:35 -0500 (EST)
Date: Thu, 10 Dec 2026 15:32:27 -0700
From: Alex Williamson <alex@shazbot.org>
To: Josh Hilke <jrhilke@google.com>
Cc: David Matlack <dmatlack@google.com>, kvm@vger.kernel.org,
 linux-kernel@vger.kernel.org, Sean Christopherson <seanjc@google.com>,
 Vipin Sharma <vipinsh@google.com>, alex@shazbot.org
Subject: Re: [PATCH v11 0/2] vfio: selftests: Find supported devices for
 testing
Message-ID: <20261210153227.18ec8541@shazbot.org>
In-Reply-To: <20261203230106.32033-1-jrhilke@google.com>
References: <20261203230106.32033-1-jrhilke@google.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu,  3 Dec 2026 23:01:04 +0000
Josh Hilke <jrhilke@google.com> wrote:

> One last patchset to address a nit from David about verbiage. See
> changelog for details. Thanks Sean and David for the reviews!
> 
> Changelog
> 
> v10 -> v11:
> - Print "No usable devices found (run without -q for details)" when -q
>   is passed without -a and no usable devices exist, instead of
>   "No devices with a VFIO selftest driver found.".
> 
> v9 -> v10:
> - Add patch 1 to require -f in setup.sh before unbinding a device bound
>   to a driver other than vfio-pci, and add -h.
> - Print the current kernel driver binding via lib.sh get_driver() on
>   each device line in list_supported_devices.sh.
> - Print "No devices with a VFIO selftest driver found." to stderr and
>   exit non-zero when no devices are printed, including under -q.
> - Add -h to list_supported_devices.sh to print usage and exit 0.
> - Use disable_denylist=Y in print_denylist_note() to match
>   is_denylist_enforced() and vfio-selftests.rst.
> - Add "Keep in sync with" comments on DEVICES and DENYLIST.
> - Refactor list_supported_devices.sh main() into format_device_line(),
>   scan_devices(), and print_devices().
> - Document setup.sh -f and list_supported_devices.sh in
>   Documentation/driver-api/vfio-selftests.rst.
> 
> v10: https://lore.kernel.org/kvm/20261201170849.296378-1-jrhilke@google.com/
> v9: https://lore.kernel.org/kvm/20261120012553.3745742-1-jrhilke@google.com/
> v8: https://lore.kernel.org/kvm/20261118064309.219592-1-jrhilke@google.com/
> v7: https://lore.kernel.org/kvm/20261106051726.3964374-1-jrhilke@google.com/
> v6: https://lore.kernel.org/kvm/20260602222941.3133236-1-jrhilke@google.com/
> v5: https://lore.kernel.org/kvm/20260602185615.3025904-1-jrhilke@google.com/
> 
> Josh Hilke (2):
>   vfio: selftests: Require -f in setup.sh to unbind a bound device
>   vfio: selftests: Find devices that have VFIO selftest drivers
> 
>  Documentation/driver-api/vfio-selftests.rst   |  25 +-
>  tools/testing/selftests/vfio/Makefile         |   1 +
>  .../vfio/scripts/list_supported_devices.sh    | 310 ++++++++++++++++++
>  tools/testing/selftests/vfio/scripts/setup.sh |  41 ++-
>  4 files changed, 367 insertions(+), 10 deletions(-)
>  create mode 100755 tools/testing/selftests/vfio/scripts/list_supported_devices.sh
> 
> 
> base-commit: 076d7e989cb69f6ded7d60f2a080eb909930061b

Applied to vfio next branch for v7.5.  Thanks,

Alex
