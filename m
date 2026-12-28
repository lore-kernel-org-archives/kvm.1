Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500552;
	b=CYBvlU6MY3e3qjwzXVlROLkKFs+93WYGSzgXf8izw7PNjP68Irk3UVE/WCXurbmYRU4o
	 Yr73zQxVTWUQyzQBB2qseN6Re+hQT/0P+qyktNJCBS5I1aUkxgTJdBYgsD9P2sKJkrD9L
	 kqJYefUf822Hw+Gfe+SrcJHDiVpEU0g30SwlyPNCsY+TdRnrvkC+cdF726Myx7OQmlN49
	 lNp31QtUba1Se0Se1BUxbMqtsomnUdjMk6GQFy0queJRUzc+Wbw0Gz6DlZVXjnae6Rsqz
	 KIJlLWgKFdky9ZnOdq9jewdmf1SaM1GQEvx8PeZxoGhY0qVHU4L9Pz385OKZKV8kckw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500552;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=P/RAy1NR5ySeAOlJ1DZi951UQ0PuUzEQcqd9GiNzsBk=;
	b=0IVwiP9L0dkwwydgQsosD/q2cUBIwHFuHP5QOE7i+D/hoN0w/cQPs0hXQTr/E3vhWfD4
	 5jZWwaEcE9ZAER66Ifj5hNn60/c+jj0ALeiLvtt8HfE3IEHx7Xs8/M7kBNAKM7DaNg63l
	 /gJs6a76m9OweQr5BAV8Y+K6sRTU0pugR512WSKKLi98FIVQmWmggdp2oKiiDTo92CXSC
	 xnbotJbYyU4+VlgPHKmlas8WhZuDcBQRGZXZfdfbaIDqIQ0H4sTbDtVvujpBRpxHsh+6+
	 LEDafC4Cz8M1pLUMK5KlAepEAVHaElyCiIA6Af0I2covv0rQd/0LYeUtNg8m+UK+htw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TBaI1pjI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3966606A335;
	Mon, 28 Dec 2026 23:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TBaI1pjI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D3B51F000DC;
	Mon, 28 Dec 2026 23:29:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798500552;
	bh=P/RAy1NR5ySeAOlJ1DZi951UQ0PuUzEQcqd9GiNzsBk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TBaI1pjIaPvyHk2u6bjz3g6GZgbmY15WWZDzswPVQ8+eUMs1E+MP8yMNohJX9FxE8
	 W9yCFvfVj3tcTGHZ1kQfyXCrW7nv3FvrIOtZFmk8GrMdwDYmrGKwM40PZ8b218hjkG
	 bwSMjsupqptESN+cKEcjxvL8Sa0ugO57qSEzsfyqeMgsR3mSKpCjl772E7/h14mz3K
	 P0sIbJv2Dn89x09y+C3ISPzqcSf6vot1mNlL1J8CYREs2Jp0gleuCwb4g/e+jfNhcf
	 L2Vzu3xmwBW+ZB3+Dr2sPHHOgO058eFieMYF5e78Nm7+1YnmpmoNWGmtpWwSiLPods
	 Kt8HG4K44iVmA==
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfauth.ams.internal (Postfix) with ESMTP id 7021F198003A;
	Mon, 28 Dec 2026 18:29:07 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Mon, 28 Dec 2026 18:29:09 -0500
X-ME-Sender: <xms:wvAya_3VF5l5yENQwgB0zxqH9FwsvVpacixFcQkcC7msKPfOrEMi5w>
    <xme:wvAya7kac3TKh2AlLGJqAODXfSpOw9yWYG2oHL7klTN8sFMCnFOWnuaAKttixz9Eq
    BNDN2NrnrWeAqxz-Njm_XX0e0WaONh8gZP1sfNFXAgVyhVGK9vEUrU>
X-ME-Received: <xmr:wvAya7-sBRp3JEWrGnKEdithRDq9wTgm1F4bWmsY22iROaFVyYFHbXg66Q>
X-ME-Proxy-Cause: dmFkZTEepQDmn/p0jQGM8AdYwTOKHQgMBL2/xkdmgGj6AVSaTFO8cBQvFPJKKI48xof3p5
    C0w4Zbe6lBs45Qqt+UDWOjLcncv0vywxmyaP6iR+VV2ROnnNOUg2SWZmwvrIazmox27fD0
    AdcebtXc0TMYivsCU53eVEFs1wbRDMJXjmpcCRfdvJaU2rAUhvJIlZWBdz6IyflX8YcyIV
    R2da0TipEQeUibSeM1t3XkpCzfF4cQsFJKwk1aywwdxHeBKE6mxFQ25ZVexvVn6d1VqPML
    I7Fs0KLbhGpBlRCFxqAY+bteYpHqQO1UyHu+r9pmjONUlc6KCVWsiBq1tgPMvDpCLjk/O6
    xZmO6qC2Ne5dqMdvjf8edaMl23TjMphVWQ4D0I7CPoIV+Z+TqfNM7/B9Mz820v4pclxrpn
    DgQGHEVfjKx/L8WB/ysBGiTJn9wEmcq2GOy/yPBvisvzT7vLshOhRB2yyW2ncsuOQSlO8F
    R2yyvspK0ez3ZLBO+MiYixR6F051/iUa+nC7Z9hykmh+OGj9pvy4RoRln24ZsL+qKMTGSi
    oIAbPhcOq/E6Z7j/wQxyw+TlcgEbsC2qEQujx1rkdla1hAmPjMLPJpKD1GDEE6nEcDej5l
    O28xa2J9pWuilL+BZLxEOYaaTgkBBdBTzGreL+Khmni3tDUdgJxuO2APaNaA
X-ME-Proxy: <xmx:wvAyayEPI66DpqnNwmR7r2uywiVRNFeb5cxCpcjeAG0kvE4dXkVkXg>
    <xmx:wvAya0mYytD_JYxKNzAlw9TSx1pw6MEEOIFFWV8RL_SLXjmlPFXQiw>
    <xmx:wvAyaxcoAOqld9skpxcx3xJP299YJpi_Xxrv1jlRVEQ3rG0BIinnWQ>
    <xmx:wvAya6BNgnwvi76zgJeLH87vI4KYtyjufEfBU6BowZx-OWWtzXejeQ>
    <xmx:w_Aya4yZ4DaNGwsgxI6ikdaiNnkeeJyjJ6Q0pbT1eVsDrTr6x743obZ0>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 18:29:06 -0500 (EST)
Date: Mon, 28 Dec 2026 15:29:05 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Chao Gao <chao.gao@intel.com>
Cc: x86@kernel.org, linux-coco@lists.linux.dev, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, yilun.xu@linux.intel.com, binbin.wu@linux.intel.com, 
	tony.lindgren@linux.intel.com, rick.p.edgecombe@intel.com, nik.borisov@suse.com, 
	Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, "H. Peter Anvin" <hpa@zytor.com>
Subject: Re: [PATCH v5 00/11] TDX: Stop auto-generating the global metadata
 code
Message-ID: <azLwYytvi7gcgCn3@shutemov.name>
References: <20261218084334.21974-1-chao.gao@intel.com>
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
In-Reply-To: <20261218084334.21974-1-chao.gao@intel.com>

On Fri, Dec 18, 2026 at 12:43:04AM -0800, Chao Gao wrote:
> This series cleans up the TDX global metadata code.

Looks sane to me.

Acked-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
