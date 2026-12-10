Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920989;
	b=S5EKTLGsPDSJyknMK4+8cStBr4mpgMvrRkCEr1kZW72LvwLEvF4IEW0DTP6lctprY8wD
	 HBXeI6pZg2fNXmoM8xrz/ymk46Ea5rdQMAcAagDvHmpbMiT/KIyKDr+Gi8b8TZrADsSJD
	 r+bqrPxAMRPhR7fZZ+vzCit76wdBUl45ITRBJio9O8q72fnFwF4tvrnSziAJ9fKfHjP4b
	 0vX13SpDq+QfWGUim3XAthg538zg5IK4citdxpWu5bPIkc9U6aAhX+j9KC06Oo6M3haGJ
	 eX7tZWjTvqnoJHGnqZ/zIdk9Md9PB2yNNl+LqhfiBKB/dvnssE05jEBBYp+zGJCtoWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920989;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4J6XKjoEv8hMzEwlcnY2BsfIBiI1carytnpIUrHjzYw=;
	b=CBp9KyoFhS6j1+/aj1O9kG2FOg9B5h1Mv7CTGJzYV0T5VqN3uIBwSgIXE3xE5+4ybZiK
	 v69M9geBqhZCWr11uVnxEaQQzrzicVFsEjVO3ooCBYuzitICdVAMD0+VQYqeocO8ZQrb0
	 Rs4M9vJubRAbp9FgnMUUy+G4oRxPk3zTSdb9ZSDNM+B/EYd07WBrbLN0tZFJXoernsYBc
	 bC9UKu4I8q0O9ZIeGz2qFyT0zksnkR4ffal9qNHnShp6SFCmg3XggUR6ZfGoEr/QSdJzK
	 Z0mgXx39M2ZS5TlVOgEbPu7tx7AMefuTVziTS0RQ1Mya7bYeo9c+R6f1wfBuLAueikQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFSUdUTv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C513D606A684
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 16:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFSUdUTv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 643711F00A10;
	Thu, 10 Dec 2026 16:43:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920989;
	bh=4J6XKjoEv8hMzEwlcnY2BsfIBiI1carytnpIUrHjzYw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZFSUdUTvkgkQ0X7O9XyYzTeeHbClBewlPrTRhq5NANFoYg8sHBgJ0CzpajnG7HB73
	 efvNf078BkLpeqlxYGjRmZG3KyE7ZcSgglc5KuVw5S8gD7Q5fv+r7zLw2neetqZ/Gi
	 GUklCCr5ZlCHblMDhLHKhjAzae0+DYjHfEpMTABwrPMxFEX5o4/4LbSx37iAIVbb0u
	 pMatMdHP24sTt1GWCiQZrYIPQFVtczSVwZYgK+lP+EqAbNfimUgrxoeTEIWkKvUHwr
	 ztLf1RiKEWUvOOR3mJljqwfeKfKRRuNl3pI5l8VtSNKgHp1aWKYraKvEv8+uiEVmam
	 /C6EjMVOSDxuQ==
Message-ID: <sashiko-outbox-261647@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 8/9] selftests: net: af_unix: Run fixture teardown on
 early XFAIL exit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ackerley Tng" <ackerleytng@google.com>
Cc: kvm@vger.kernel.org, "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261209-selftest-teardown-from-anywhere-v2-8-fa01689bdf1a@google.com>
References: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com>
 <20261209-selftest-teardown-from-anywhere-v2-8-fa01689bdf1a@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 16:43:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests: net: af_unix: build break in so_peek_off.c from
  __bail() change
- [Low] selftests: net: af_unix: missing Fixes trailer for e254c212cd9c
--

commit f272f31766678ae913a148d7c0a350473517b2c7
Author: Ackerley Tng <ackerleytng@google.com>

> selftests: net: af_unix: Run fixture teardown on early XFAIL exit
>
> Calling exit() directly inside a fixture test bypasses in-child fixture
> teardown. As an example, in unix_connreset.c, the datagram variant
> always takes the early XFAIL exit path, skipping fixture teardown and
> leaking the temporary Unix socket file on disk.
>
> Use the harness exit helper so the socket fixture is torn down before
> exiting with XFAIL.
>
> Signed-off-by: Ackerley Tng <ackerleytng@google.com>

[Severity: Low]
This fixes a socket file leak introduced when exit(KSFT_XFAIL) replaced
SKIP().  Should this include:

  Fixes: e254c212cd9c ("selftests: af_unix: don't use SKIP for expected fai=
lures")

> diff --git a/tools/testing/selftests/net/af_unix/unix_connreset.c b/tools=
/testing/selftests/net/af_unix/unix_connreset.c
> index 08c1de8f5a98f..2f37157448a48 100644
> --- a/tools/testing/selftests/net/af_unix/unix_connreset.c
> +++ b/tools/testing/selftests/net/af_unix/unix_connreset.c
> @@ -164,7 +164,7 @@ TEST_F(unix_sock, reset_closed_embryo)
>  		snprintf(_metadata->results->reason,
>  			 sizeof(_metadata->results->reason),
>  			 "Test only applies to SOCK_STREAM and SOCK_SEQPACKET");
> -		exit(KSFT_XFAIL);
> +		test_harness_exit(KSFT_XFAIL);
>  	}
> =20
>  	/* Close server without accept()ing */

[Severity: Medium]
Does building tools/testing/selftests/net/af_unix still compile with this
series?

Earlier in the series, commit "selftests: harness: Track current test
metadata globally" changed __bail() in
tools/testing/selftests/kselftest_harness.h to take only one argument.
In tools/testing/selftests/net/af_unix/so_peek_off.c, the async macro
still calls __bail(1, _metadata), which fails compilation of the
net/af_unix selftests with a too-many-arguments error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-selftest-t=
eardown-from-anywhere-v2-0-fa01689bdf1a@google.com?part=3D8
