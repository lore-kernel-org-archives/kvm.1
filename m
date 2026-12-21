Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860899;
	b=SJjtbSoH1XtV6FtN2BDMTdtwt6kM7+fwjpvT5IRYRgYFtdrZHAx+oRPoo0ewVOxfV5SQ
	 N8VgZ17xDaITm2iCR6kSW98QqYa2MxLUlEFDH5wMER9a35LPHjzPBdf7dkj0rBVd3FiBf
	 vin0GLTDl5xQQFg96jSF1pMPHSdj5Mi0vzGZ9sUMwRWScGU6tciQYp6YJyxjLrDCkfHJy
	 hhHhrHT9rF3G5PQfOcLwFM1ap7FW9kHQlun9UxVXjAzTD7jZfcGVolorRBYs+PJnYAoSC
	 SxrhzAmAI825aSBYB8iwZ40LX99U5DJHLmkpw1fjnJR2I+l8kjtuQVPnAF8uXfBEwAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860899;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0p0AxlB9TDuqcBNFh4k2tX2WTq48HynKhwyfWc2KWeY=;
	b=y2vZ2+JE1fzYIfUEXIkmyoCglaHvkuiz6ztUO75SqbMaI+SwUH72OHBscZXg9fxME3DO
	 CPoqt7TW5I3hse7DJuoisAOzOyE4Y/xawao+GPPKyHw2Hlwf/g5pGxk7s4XwfDCuy/ljh
	 MSUZAUXwxwipM8KWepSnwJq9LLnJ3Z3zTWipf+Xgtt6pNWvJ9WzIF+Zn/iWWOIKRvdNza
	 En9l7jEeuOaGCIp3fvET1o+bjw6vdJFMfNg3qRF5tfU/ShK609b7AjhYkezSuuuAqxwvR
	 qm6/6Vg40C/owhrz5yB0S6DfPKyvGnw3YHhxgIeodbsdM1CP+JaR4rE3XNC9cm9ryuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2U1vFzk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E876B606A338
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 13:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2U1vFzk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84EB51F00AEA
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 13:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860898;
	bh=0p0AxlB9TDuqcBNFh4k2tX2WTq48HynKhwyfWc2KWeY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=V2U1vFzkRXkz4hZBd9Fg8N37LZ1crU7pyQANrTo5+4jwQbFoFwKkDsHnm1ZetQY6S
	 YXYEYa9gD9M+5AAmg/V7ym/DYDTRSNoxQzzSdHII2x7XcpO/qxBnl6Wzvvm0UE1qyK
	 YUmYcpEQPzo6TL/C1ct1yWI3GwwunlGtACKi2e5V9DaoRriaU8Efdh6/hksdPbStse
	 VVowDeRPxrq2o7GGjKoXnbMfK1zsxPz75ja6PLTbJ1Gz4e0XZD1+223AlXGP+P5Miu
	 KKW3OeFfir68zR2Fg9bcc4/bz1H79jdyOQd8/VgB/ICo2npi/vopf9DCJ3fPLjfZkJ
	 IuQy4vJKOgUWw==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c59da68672dso59665166b.3
        for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 05:48:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEj8TTbHqXVeX0N0FJFBEOHdbqRpUe9lpCT8hvrOuzEbK9+vps8ruHrIplkt6Tm4Gf4LjE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsgzHbCxSSSMsNspZ8CXVS5FAvrYOfECaXpMGKtGibtTL0ZJfk
	NqFk9QY9oIFabUfjDqG02tRZfPVLP22e7jii7eouJeV3c0mvlmGTpAltrl1PtjRsnrC3CX2V3OC
	nG5P4wyRA+a/tVvLnOW7YwKjzHrVEcvc=
X-Received: by 2002:a17:907:968c:b0:c46:8913:d89d with SMTP id
 a640c23a62f3a-c599c65c660mr437596466b.14.1797860896977; Mon, 21 Dec 2026
 05:48:16 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com> <20261218-rt-mips-preempt-rt-v1-21-860f28dc63e9@bootlin.com>
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-21-860f28dc63e9@bootlin.com>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Mon, 21 Dec 2026 21:48:05 +0800
X-Gmail-Original-Message-ID: <CAAhV-H6xZQA+VT-qE64-bUJoBgVhf2GnK=t22PpEJ=D+dMH37A@mail.gmail.com>
X-Gm-Features: Aa3M54oS2UtZHkAfSg1ik3lmMACSaoRkvCNI5pWeaSIucGRX-91BbXNst3PtX5Y
Message-ID: <CAAhV-H6xZQA+VT-qE64-bUJoBgVhf2GnK=t22PpEJ=D+dMH37A@mail.gmail.com>
Subject: Re: [PATCH 21/21] MIPS: Allow to enable PREEMPT_RT
To: =?UTF-8?B?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Paul Burton <paulburton@kernel.org>, 
	James Hogan <jhogan@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Dengcheng Zhu <dzhu@wavecomp.com>, 
	"Maciej W. Rozycki" <macro@orcam.me.uk>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Kevin Cernekee <cernekee@gmail.com>, 
	Jonas Gorski <jonas.gorski@gmail.com>, John Crispin <john@phrozen.org>, 
	Petr Cvek <petrcvekcz@gmail.com>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
	Wu Zhangjin <wuzhangjin@gmail.com>, David Daney <ddaney@caviumnetworks.com>, 
	Atsushi Nemoto <anemo@mba.ocn.ne.jp>, Paolo Bonzini <pbonzini@redhat.com>, 
	Sanjay Lal <sanjayl@kymasys.com>, Kevin Brodsky <kevin.brodsky@arm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Qi Zheng <qi.zheng@linux.dev>, linux-mips@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, Theo,

On Mon, Dec 21, 2026 at 9:05=E2=80=AFPM Th=C3=A9o Lebrun <theo.lebrun@bootl=
in.com> wrote:
>
> MIPS meets all requirements in
> Documentation/core-api/real-time/architecture-porting.rst:
>
>  - IRQ_FORCED_THREADING, with clockevent, PMU and IPI interrupts kept in
>    hard irq context.
>  - Kernel preemption.
>  - POSIX CPU timers expire in task context.
>  - Soft interrupts do not run on a separate stack.
>  - No FPU or MSA use by the kernel itself.
>  - Exception handlers enable irqs before sending signals.
>  - Locks taken in hard irq context are raw spinlocks.
>
> Allow to enable PREEMPT_RT, except with MACH_DECSTATION and PCI_LANTIQ.
> They take a spinlock_t shared with other drivers with irqs disabled:
> rtc_lock in the DS1287 clockevent callbacks, ebu_lock in the Lantiq PCI
> configuration space accessors.
>
> Lazy preemption is not supported yet, as MIPS does not use the generic
> entry code.
We have tried generic entry code for MIPS:
https://lore.kernel.org/linux-mips/cover.1634177547.git.chenfeiyang@loongso=
n.cn/

Huacai

>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
> ---
>  arch/mips/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
> index b87def49930f..68eb5d97b5f4 100644
> --- a/arch/mips/Kconfig
> +++ b/arch/mips/Kconfig
> @@ -26,6 +26,7 @@ config MIPS
>         select ARCH_USE_QUEUED_RWLOCKS
>         select ARCH_USE_QUEUED_SPINLOCKS
>         select ARCH_SUPPORTS_HUGETLBFS if CPU_SUPPORTS_HUGEPAGES
> +       select ARCH_SUPPORTS_RT if !MACH_DECSTATION && !PCI_LANTIQ
>         select ARCH_WANT_DEFAULT_TOPDOWN_MMAP_LAYOUT if MMU
>         select ARCH_WANT_IPC_PARSE_VERSION
>         select ARCH_WANT_LD_ORPHAN_WARN
>
> --
> 2.56.1
>
