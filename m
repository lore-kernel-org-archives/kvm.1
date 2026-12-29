Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502816;
	b=NiZkuUMexg+8gaMkeNZCamIAMeLEt/D4YPw/aCzZ1DH4B2bCwMCA+JgxSNDt6Vdc5fsR
	 w2VP5KJPabAlTbSEwVvt3brHgxeH5WwYqVE5vtmi45gAYmCWmK5s1Llny1CjjcT/A9geG
	 1hMeJAnZitvFz5DmMSWH2e2b2fMAoSFkVnpMTRnLTt4hOhpzVdKpjKKikOaQBTkY5tpoR
	 hSj45xfhxboy6XJH9yDVNaWpcJdFLIPzrbExTo+cY2cdL+2XZnXx9SGprNDWY0KNLOV2a
	 ykUYlHDjYZ7e3vvCZKZImOOqvsMbE2OQ+sVdVBzujISWtYVXSjWCHxRRmM+an/T+EPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502816;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=A5JvCg8E4+UfR0mzktfhNZzhdCQBM6c9h0052mV5rDc=;
	b=MyJxM0S14x3N2+2Qnd6YlabCpoWiJLVTy+9dfKEV6T0Hgv4k55RJasYpUXb8PMW3SVz7
	 8PqhDu+KGArCoKYaTnlMMzrc6JDQSnYvpTegs8+yjDrYUIa8MNfd1NbeaF9G+EAjt/jt4
	 bh8TFot0adKJ69nhTcQC0JGMHwyJA4KuuOUvVk6n/SfodN+yRfkW7LS72GNhm0VYJqz8M
	 QlnnRpfQHomtugKzv48p2CKAPuLGyDmTwK7LIVhCh1KlEhCofgKV11kQhPFCvezvw1nXU
	 ZMI2l9Cu4P98hyck9l2RIMqMTMBarkPAZ//kBkw2cVEGzcYqQxJu2gjOtaalmncdNiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MlS+fz1x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC3A606A687
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 00:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MlS+fz1x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63DDC1F000DB;
	Tue, 29 Dec 2026 00:06:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798502815;
	bh=A5JvCg8E4+UfR0mzktfhNZzhdCQBM6c9h0052mV5rDc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MlS+fz1xoFABwBYKoWal8vZLQOb/cYg9KVFH8L+i6DlsWs01E57I6BGkJBbca5GYx
	 2XWsuZsc5ZKd8F8aOu3zQUruYArvraJ+dpZ/bGpIy2henCP1Ipc+eVWDPmx7f1Idci
	 ngUiJsnXXryM3XEcLOOliFvh1TVaiTNXzMkX3PhUTy7EuAfQXLTn3YuLTGh/FHjpkW
	 VUm7jKe3t1O5os7nPJ75dFv2riTQKsZ6XDVPyHrE/UNNVMxNtu0morgR7djojZ/B3j
	 UNh0Hp0lxcA/M78Qmipa10a9b5vEmPRalxQisEU/6ZpTxsWcngcMqPpwufE8FjXPJD
	 V6Kz3eyN/88RQ==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.ams.internal (Postfix) with ESMTP id C516A198003A;
	Mon, 28 Dec 2026 19:06:49 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 28 Dec 2026 19:06:53 -0500
X-ME-Sender: <xms:mfkya2vzKkidNrHBxq7qCdMhTsPwUDWUITdbsMt9RAdIWzdxYIwL_w>
    <xme:mfkya3pyRGTiW6G9E2ljL7f1vT6eEhFE-kMjIm-4gYdXyC75j7ryN4LmctH77C0Cn
    A_NaVS9vlfrxlVtoAUrLz2lUSxqdFLsGlH4oCHvqkO86wZHCR4_eBQ>
X-ME-Received: <xmr:mfkya47ARonraKcIEBtp5AibnlxaT8iRRQsW1Df3GRkFGgu8ECY5zIDXCw>
X-ME-Proxy-Cause: dmFkZTFDmIPjjYBDr3EpqZOEnIPPq8TUjmPjqmqI34w8QfwFMnqbiTm510Reypxo1BBaJz
    foqTU7voGy1Pb6uOG8Vz4mgKNMxCEX9uAfRoa+repLCmT8nNp78W6klK0V24nP0GyjPUnb
    IibmKC0tEFQpdYXDTbGy642niGYiF6xUWdTwu3e3Gu/9Ra8LjdXChaBxVuEcH45cWn7y56
    K1RTvydmfwBT1GAIS/YtGu1jMzMds+OmftTYrixVnElST9c6UcR+1tVQajn2iRhsjZQ9LJ
    8cSwYPEyLSIt6DK+qqmKQhVMbg6eOsW2OIcfMlJ2RQDGwUQCOtNHbwSvRdeDtCdkKkR3Cd
    jyL5YnQkWU8oSLuuQyzPhV5/6KSe8bZIeRdugk0uZTknePXpGUfW4zYTjKHlQVCoFDsp8X
    5wERlkMEy8gXvpBs6yIckoPCaTCbCPDy2TphsIxC/2A39/EBmppRAzgkZuofLbYTstCjH8
    fa67xq5Qg5bEyAhOeNAFaP/DXxJ3tMVSGaTCPEQC2C1s0pM+ApSLWEE3RhNoQ+K1F877Ui
    61gNujD2cQy2X6b0cPZOrvvOirEttVMA+OpaiL6t+k8nO3iLbk8i4EsWxev+48zXXr52Yl
    Nn5xlnQNYI9NNImQhVnx5S04kTO2cb6sWFk6QoQgZyLL7GuF3Zwr+b3Z6guA
X-ME-Proxy: <xmx:mfkya8zykplcg9XifByhc44ToIyo_kjkqpBQ2t4NAj9IxEYhXjZZkw>
    <xmx:mfkya4RIOAfkRCDw_hZtxLCrMcD7vqfItm4LGNlKYbG7akd_qxF4bw>
    <xmx:mfkya-9Niie9sjZJHG-sN-Qjm1ZUbB3KE4E7nZ8R1AEvipwUg61q1g>
    <xmx:mfkya6EbKc8DIJY_rXLAqjLvyJLHWlCclNYcEkVwNy-5U7Odr0i6uw>
    <xmx:mfkyaxxsJ0mk-tmpmnBtlr6sa7cFzBs7uKhCyC-WD2fcnGgXeoRvv5gX>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 19:06:48 -0500 (EST)
Date: Mon, 28 Dec 2026 16:06:47 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Xu Yilun <yilun.xu@linux.intel.com>
Cc: x86@kernel.org, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, dave.hansen@intel.com, kvm@vger.kernel.org, yilun.xu@intel.com, 
	xiaoyao.li@intel.com, sohil.mehta@intel.com, adrian.hunter@intel.com, 
	kishen.maloor@intel.com, tony.lindgren@linux.intel.com, peter.fang@intel.com, 
	baolu.lu@linux.intel.com, zhenzhong.duan@intel.com, chao.gao@intel.com, 
	artem.bityutskiy@linux.intel.com, nik.borisov@suse.com
Subject: Re: [PATCH v7 4/7] x86/virt/tdx: Don't enable any add-on feature
 when DPAMT is on
Message-ID: <azL5Jp9sQObwZknZ@shutemov.name>
References: <20261222-tdx-module-ext-v7-0-712075981c3c@linux.intel.com>
 <20261222-tdx-module-ext-v7-4-712075981c3c@linux.intel.com>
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
In-Reply-To: <20261222-tdx-module-ext-v7-4-712075981c3c@linux.intel.com>

On Tue, Dec 22, 2026 at 12:26:14AM +0800, Xu Yilun wrote:
> Like other memory handed to the TDX module at runtime, the TDX module
> tracks extension memory with the PAMT. This means when Dynamic PAMT
> (DPAMT) is enabled, the kernel needs to provide DPAMT backing memory to
> cover the extension memory it gives to the module.
> 
> Simplify the initial implementation of extensions by skipping that DPAMT
> maintenance work. When DPAMT is in use, just don't enable any TDX
> extensions so that the TDX module will not request any memory of this
> type, avoiding DPAMT-missing errors and TDX initialization failure. For
> simplicity, force the supported add-on feature list to zero in that
> case.
> 
> Don't worry about bisectability because the extensions can't be enabled
> yet until some subsequent kernel change enables a feature that uses
> them.
> 
> Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
> Reviewed-by: Chao Gao <chao.gao@intel.com>
> Link: https://lore.kernel.org/all/20261126005417.976523-1-rick.p.edgecombe@intel.com/ # [1]

This [1] is no longer referenced in the commit message.

Otherwise:

Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
