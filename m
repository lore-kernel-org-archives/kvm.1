Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990572;
	b=2/02xvjjiUfLFBRgEISCe6C+lYsG+aiuh5IPm8TMK/+HTpy8jjDA17otCprlf+cNFZJf
	 V+ADuLoi6CJoQkpboQHsl01FgcYB+enLQCJR4FE+rCrYpxeanAbxsexNvB1QYUQY0rqc4
	 YD8leZqjT1HKq3VIMYYhuuMi7/vkeHnv9b4oNZDxVLXwZEtn7hzaviMeizrH1HlhR3KXc
	 IomojBEt4Hsst6CreCVOZQZiiYWGjWf6eV2O+7Cqhq0Moj2g16PlH5P++bWyaBPk1XXqt
	 r0sOTNTJEOfV3Cp11934dsxHyu1zgtvQABo6HzcSt+7DGs7yXwTqPgFrRZ17tJg/m8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990572;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=eA6JU4xEJrVXB8njYJUVgtt1p7Hal9rJS2M0VJf8ohY=;
	b=Sru2nXdgQyz1B2Rsb+yMZijjJx5L6wPazy+yTryKkpVeM74bD3aoDMuM/tdjU8yTalpI
	 JY157cSJ9ciJq9jBmOzWycRMMQgFYYE6/Ejds7R5Vk2mlFQ7vvtbH/jDTBismw5uPHrQT
	 Ja/UxsFezb0UqmOmuZFSaoODu8+128kqSIraWR0VK/gmUsbOx/QrBZiQb8/rmFAhFo/Su
	 3WBBoQgnedz5GcU24VtUpYuMJ4PxRMWwxaePUZqFbr1cfenH9477kzk+RA39AKaofc7+x
	 AReivV+xGxgo8/brLPHZEg805GYrdajhxgmzPk49f52CDbv5aunTtbsRqpFDAyKqk/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="djhENJx/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE298606A31A
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 12:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=djhENJx/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64A081F0092B
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 12:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990572;
	bh=eA6JU4xEJrVXB8njYJUVgtt1p7Hal9rJS2M0VJf8ohY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=djhENJx/U6OPT8KhoU7P0Csy+UT/8iJXxqAhOWI14CD9ESR4KYm0fCa7yfvv1szKk
	 yIdu1lSsPK0JYqQdEotaAuO/kAMbwQHgtONhZvPY0PyQ7IJi72NcVizmwRK71EKs0m
	 d9bMeG32xdNbuxNkZQ4H36iG5fIKQ6igaM+24GbSMzQXhEgQ3Q7T1xubSf76iNxUul
	 sIS1hBNqymYNHBiVeCfo8/e1JCCYgm3EcxIdZNlM72k6dDQEM1Gi4723ZZWvGOp84M
	 obEetUMshMpE5Xn7O0IAcvTHh/T0AXjazUxLlj3WBUcTNXUteHWEyVyejsJM/aN92b
	 45TF6kZ1nECiA==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id C9D65198003A;
	Fri, 11 Dec 2026 07:02:50 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 07:02:50 -0500
X-ME-Sender: <xms:aeYba1GmaCmZXfgpRUOJgv_18aLfUHDV6QYfbtVGrhm6RYfM0FA0ZQ>
    <xme:aeYba1JqNhMzonXD6ufFWFsAh5fUif8EyeNdVRwZIUkcwpNm8UqIxp2G5fWD-vXzS
    mDGvK3NJ7D37NkM2TecNdwzDq7e40gr3n5Lqie6ZLBjgOCw7DJ1AsnWqQ>
X-ME-Proxy-Cause: dmFkZTGfZipQ7wGsuVIjaM6FnFyD1vOsEHPO/v7AB/hFu38kXkENQJDy3v897plhyahK8H
    ZB+zhQ9CP4Ta8Nnl0W/Es0JBxJ54wy+Qscb6h42jvGiB96GvglQNH88XbS5DoSmRGEmisp
    YCxkBepyCn5luflImmbuQUYwruVgmSwzXMKAuLK1JyhSRMB22DH7vRsTaNPByBYKnqQRuI
    hS+dcf9tceTzh90Oz2fHctnmRWg4Rd9UiXqBZkS2m4fRavtONfwVNAN+6XidlKzCxqZFmn
    m7MPiU5Wlfe1f4OSbP2ZPGxsWABikhVPrXazCdbcdQx5N0PuArKk4aSzAYEZrU9uhUAUh2
    3yL5HzNguRNAxYwflGgpBuA6SRhx/3rGiGoIgVAwNM3UoGEH+LzAt72OHiYUVoOu7Cl9fp
    yEgNoWPjI0NJ3D+PbCix/YkU69pjjZF2FVxLWxDWED77Nw8bzmSHMw7uSRjIGv/2GP2TI3
    UO1wtKI7hmy9T5eJqZDyd003tZSbvCye68EZdiRN+2tWpngDTJBS+x3hnTf2j48WM2CAIn
    uzunTwyCqKWYMogrFxp14ffDA9axRHvMQX2lS2ZbjxEIQF2E/p1JIw+Qe+KwuAZ9hyqjCD
    Eg/+vU6tppq7Dn5TTdWqU3ddxXGHrKK44pMjeDO4G0d852HVIopVDr7rV1Kg
X-ME-Proxy: <xmx:auYba2aPuB0l6sfDWrb09EwDUk0Cr8q_rBopKseKqlT9G3Kjn1iS9g>
    <xmx:auYba9Hz4xXeoifPCxizVTvjEtNTzsZwkmD236K0SLdHNBJEZ60M8A>
    <xmx:auYba6zwi2rF2CIY43WyN9wjMVyS_1VxYTctSD7aWXJ2cxsXZTZR0g>
    <xmx:auYba_lwTQKYoqCXY9__9YSmQzv-Ob2SfZh4GZ5wkADi2Afb2W7VZg>
    <xmx:auYbazmfegjtgL0hI6d3WqTpw5DMt00dCjsksYMQ2he2U0Hvz1A2uyYq>
Feedback-ID: i36794607:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 9222E32A009E; Fri, 11 Dec 2026 07:02:49 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Ad96sRbd30VJ
Date: Fri, 11 Dec 2026 13:02:29 +0100
From: "Arnd Bergmann" <arnd@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org,
 "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
Message-Id: <28cb254f-af41-421c-bad0-b2f6f1c0549d@app.fastmail.com>
In-Reply-To: <sashiko-outbox-261412@kernel.org>
References: <20261210145406.2786343-1-arnd@kernel.org>
 <20261210145406.2786343-3-arnd@kernel.org> <sashiko-outbox-261412@kernel.org>
Subject: Re: [PATCH v4 2/4] arm64: dynamically enable st64bv0 for SVA
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 10, 2026, at 16:12, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Should this section also document HFGRTR_EL2.nACCDATA_EL1 (bit 50) and
> HFGWTR_EL2.nACCDATA_EL1 (bit 50)?

fixed

> [Severity: Low]
> This question rests on an ARM architecture detail that could not be confirmed
> from the kernel source: can a CPU implement FEAT_LS64_ACCDATA without
> FEAT_FGT?

no, ARMv8.7 requires FEAT_FGT

> [Severity: Critical]
> Does deactivate_ls64_accdata() need to call update_sctlr_el1() to keep
> hardware SCTLR_EL1 in sync with tsk->thread.sctlr_user?

fixed.

   Arnd
