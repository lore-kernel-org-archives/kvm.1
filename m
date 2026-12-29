Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504295;
	b=LvzVt7wGgJ5PIrEEpwPWO8/P3+edbRGNaj3WMD9AxBLQuVhMcRB1tZdkxKtR38kAbBxF
	 Ae5di8/qSy9HhO6F979NvTn0TLK4AV/qLJFrtK39VvyfrMVrTvGana41y9VJbyMM79pho
	 SDfyR2qUKzSpUwtGHAmiKGSULWq0tUNy/ktHvmHWZAHnSXuDz5DX4dKygoWk8ZDTEby78
	 ov2Y8q60PW8rJRVGpHFqzuqkVL4usop2AJyPl7qur6QRU670+4wNcuasVOkHeZtd5bx0U
	 jFAgFf12o1niFvQSgd2oymIMGn3TJAbcMa0iDOb8agFGNky3ESIKncNHyywZRk8DnIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504295;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=OxR0GNVSlPGA54wBc8y3H2o+VUsAHjNaqkmFtPi3iX4=;
	b=kvXfZTBtj92bWXt8/F9gRm5MJOHWUavJYHcSsbhsbECXRwBjlCAkRAYvueNKfyOkwPPq
	 Ieg/uI+KsoemhGIxn1QUIqZbzWM5w260AvzYFb6mQ4i1C+xTudMLWK7249UlXB+I211/0
	 zLslalK/862lsI9TGU+bQu10fecZPW6zMl9etC9s2evC+fYSpbfmcruKARcnRZTQVBCoD
	 Sn2tyMgXOc9oNDISmTH8//EkYX/yoDrOAhQTXxjtVmnYLx0DBCEyURxF4ZPIq8fK8ucfX
	 ntyQ/Ih2S4Y4JjsAGQMtvTfWG7AYA6y7oJhVMRylSc25c4kNnoAsrg1exhbxBavs/yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gO/EASx8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF883606A330
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 00:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gO/EASx8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD3531F000DA;
	Tue, 29 Dec 2026 00:31:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798504294;
	bh=OxR0GNVSlPGA54wBc8y3H2o+VUsAHjNaqkmFtPi3iX4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gO/EASx8pUHHfYzV+rGrfN6xH6HCrIjEBONEQ0JyhJZUpZzpau8kxFfbKMYfQdqxc
	 7+ZzK02njuIathyXbpc4Tx5MGLYISDOiwfareYtE4xQZHAcBeVjRES7uHJbZg1Hn38
	 FI4tMdTzXsBvaRQwa/iHq28SzRgsHieXgjF4ZvyNmqVhpoqUJnyfBOXw5FAxQSe6b5
	 IAt9+VV8iHUG8xrU8NocoAsLSESfgAacFbYQ/B5fjffaQjhIk0fDDgf8XYn0HNOWEH
	 KUreXob+WQ3/VSRmFodMA63dMlGBRnTbOA1blYchpI3O/I5eL0jIshA5TEqSI+zrZF
	 CZYSquTX8sjzw==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.ams.internal (Postfix) with ESMTP id 8D904198003A;
	Mon, 28 Dec 2026 19:31:29 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 28 Dec 2026 19:31:32 -0500
X-ME-Sender: <xms:Yf8ya4OgXmV3-z0JBXHUhgarvtVn43JX1UGbAbkFRa0dnIgv-mIqWA>
    <xme:Yf8ya-OqQB-RbhvFW-bl32ir7YsOEPilIHSehQO4KyEW7wBljzMDNRFYQRR0sOaSZ
    5jsXVc2r5t2oOtpn0BORPAt-S6sEcLoPiyN-WS8813vKSBNb72W-Hc>
X-ME-Received: <xmr:Yf8ya7dJtQl5V7SLzaj2cGRgcE8RUEmBTIkJ2TRIo853dE0SRWw_gKx1fw>
X-ME-Proxy-Cause: dmFkZTETr+6IacOoff49lfWf50QhAOSBiBwD1rg1zTr/wBB/HzEof0hNjCxsRSoAmKJh8w
    KUnmvI5fZugMSU3ll9nGnDkFB3IYS9qpG7JhNtsOozjxR+dVfwC0EgmVyIhGZPUWqx72Wa
    2N+3SvuQ/wByigCdYVUjuI6naV5PTlHoS3TpKiWrmka2XC+QUI4ZLP/OaKdYZprXX9/qHJ
    UyL0hg+G6yn4UhQ4txgOYgFulIOFxaO0K3YpJZ8yhQjCTzJC9wmgPHFO6GSbiIKvEzncfg
    Orc5pmaccROu/VF4liE5ZKJMRdy9zt1laDaXMcCl5Er9Lmp2qtMRj8ePEVRQrpA9iCvusm
    f092UxLKimVBWCearrHJy8c7+416w8HwMzN9PhhyqX0L18cVkHrQNecjYIVzbU2zZIrpMp
    SzyZENKZ80ubO2T9/whGScW0p8oA+cdVqV8TkVTJXtOX0eNCsbZp+6Y7Hus5t1SW5p8Npv
    lgH8EZ1P4MlAQKwHEsJ/aYTLyAd5ggFzfWmp0h095/HFOS5cE+gsM0WL2mElJ5S39IMlro
    5dx5zkl/K/wuDcxkIFi3siMyOdovhxOAPQg9CF09vhVEsTRF2AtDQzKgFaJm4ht7NqiO1g
    TusfqDMJnmOxG22wSpyzCelyVo7EuxbjmIE4THODSCUUFdI2SgIw6XG/2YgA
X-ME-Proxy: <xmx:Yf8ya7cFEEVFDJ06usJT5zHMgKisIWyIoJF0pIY3jecfoR91mf-JXQ>
    <xmx:Yf8yazeF7cC_vqfJbkJZbOeOvPD0DoSHL6JY0UMw8qcafVVrxRdXhw>
    <xmx:Yf8ya0lBxCm-uvkU8isQsh6lygSgQxC1vEUOc9hATO-GCqwdDqUT7w>
    <xmx:Yf8ya15oNMW2JVRAVZRfu2OyQorsOiDGyf_G838iKbXYpwo32SD2qg>
    <xmx:Yf8ya8srKDvJQHtgKv93Jp78A9IJq3O1dM52Iqtp506IQHCWXjibGHT3>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 19:31:28 -0500 (EST)
Date: Mon, 28 Dec 2026 16:31:27 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Xiaoyao Li <xiaoyao.li@intel.com>
Cc: Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
	Binbin Wu <binbin.wu@linux.intel.com>, Xu Yilun <yilun.xu@linux.intel.com>, 
	linux-kernel@vger.kernel.org, linux-coco@lists.linux.dev, kvm@vger.kernel.org, 
	chao.gao@intel.com, baolu.lu@linux.intel.com, zhenzhong.duan@intel.com, 
	kevin.tian@intel.com
Subject: Re: [RFC PATCH 0/3] x86/tdx: Consolidate TDCALL wrappers into a
 single __tdcall()
Message-ID: <azL_E55EmiIR1gWv@shutemov.name>
References: <20261216085857.342240-1-xiaoyao.li@intel.com>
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
In-Reply-To: <20261216085857.342240-1-xiaoyao.li@intel.com>

On Wed, Dec 16, 2026 at 08:58:54AM +0000, Xiaoyao Li wrote:
> Dave, this is not ready for you to look at. I posted it to collect
> feedback on whether it is an acceptable direction for upstream.
> 
> This series is motivated by the discussion in [1], which found that the
> TDX Connect guest support [2] needs yet another TDCALL wrapper,
> __tdcall_saved(). Instead of adding another variant, this series
> unifies the TDCALL wrappers into a single one that works for all TDCALL
> leafs, so users no longer have to worry about which one to pick.
> 
> There are three TDCALL wrappers, __tdcall(), __tdcall_ret() and
> __tdcall_saved_ret() in the kernel. They only differ in which registers
> in 'struct tdx_module_args' they pass to and copy back from the TDX
> module. This puts the burden on every caller to know exactly which
> registers its TDCALL leaf uses for input and output, and to pick the
> matching wrapper. Picking the wrong one isn't caught at build time, but
> silently breaks at runtime: __tdcall() drops all output registers, and
> neither __tdcall() nor __tdcall_ret() loads R12-R15, RBX, RDI or RSI
> from 'struct tdx_module_args', so the TDX module sees whatever values
> happen to be in those registers instead. Every new combination of input
> and output registers, like the __tdcall_saved() that TDX Connect needs,
> adds yet another assembly stub, declaration and comment, and reviewers
> have to check each caller's choice of wrapper against the TDX module
> spec.
> 
> All this complexity buys very little. Using a narrower wrapper only
> saves a few dozen instructions, which is trivial compared to the cost
> of the TDCALL instruction itself and the work the TDX module performs
> for each TDCALL.

I am not sure about this.

"Only saves a few dozen instructions" needs numbers. Could you measure a
cheap leaf in a loop, like TDG.VP.INFO, before and after? And the paths
where it can matter: TDG.VP.VEINFO.GET on #VE and 4K TDG.MEM.PAGE.ACCEPT.

I also don't like that __tdcall() now overwrites @args. Today a caller can
retry with the same args. It gets worse if the host side follows:
sc_retry() reuses args on TDX_RND_NO_ENTROPY.

Would two wrappers work? Both pass all input registers, __tdcall() leaves
@args alone and __tdcall_ret() writes the output back. TDX Connect
doesn't need __tdcall_saved() then, and the only choice left is whether
the caller needs the output.

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
