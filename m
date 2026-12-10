Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945999;
	b=OawSjO3KPl9G0l5G9GUwCgGI2x2NDMisB/Q35MzkbJ7GKwLKNwRHOmNpQ2mqDnN8lI2z
	 wfoKonYYJbmS8GOBzw1okXdymUjbn55tsjjvIQdx/qkGZZ7v6+xIozbXcwi4KeD63la/l
	 3Y92QtccQsDZwfLIJ+50eZthqp5hBq3j7CFYRB57oR45rHRVyrdfB62riaXLiPGP7y1NP
	 kc6ccUxwbojAnWPfa2K94bUU4er6VkFGWsIhVT+YqSbQWDq8nMHXOZ2MFkN686IftxlXC
	 yHFOj9t+MNGvhIkvq7olAU2jdw0rJKDbLSNV8FsZhu9pd5v0g4xmflrEGQhxZ5fM/NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945999;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WiHcRmN6at929tFZbfGItr1zCBmg3AqkRtBdLF622rI=;
	b=HCCEu+P9vmei4jsUp+ho9ZIiGh51n8QUTZOUOZ+ijhb1ZI5hpM1AKdSj274EMZQr4zwK
	 JXuP4SZHcYiP3A6hp8TO+wBYQSdFLgGIBHDqE61VyfhwaA+YuyuepyurhmuJUo/UfHVx5
	 LRnSYFOnlzHuFOV1O+n/jDMimkU34vK/xxg6YAOWMUzd26+D+JF6w5yMInFTafT6kcgBY
	 Wjhg2Dgm0cq1Cqtc/OqRR63vM/Q2v79HvP+EDMBLbkKgc9Itwd0KPbE4Ei5P1Lvz/Ce9p
	 D/ifN4xUI2NJ+C4yIoo+Ykm9jTzHiaGXu6L0gYoMA4Lw+3p2fbsVkXSlMRzdXAkYA+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFj2gR7X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13EDE606A686
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 23:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFj2gR7X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2B3E1F00936
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 23:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796945998;
	bh=WiHcRmN6at929tFZbfGItr1zCBmg3AqkRtBdLF622rI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FFj2gR7XtI7uJPefHuopYB/2PRMMHSmSaDx6x7KUl+ELEvwNWY/+r60kbyfAyTRbD
	 O9H2zJBG+4BsmdFk2bb3BpCVWRlZWnVvF/44oEaK174hpf9RAcFi1tiAYghY4mNkFQ
	 l0I3pCSIbIma302hDqS9qfttP4qrIedz19ytnoWfzwYhkADJMWnulADgSpCMFlkVSz
	 0s5R93/tMrryOb3YBuql5JyUbW1AjLFjJmTLUjtjPhmiJNInG6m7rWVhhicXSojPEg
	 JkI9Letnv3yJIdx3uMyI3cFlPdU1jXXRJTrBgEIcHt+26htQ5KLo4Cofq+TKC4jdxw
	 kejIKBPkgsJ8Q==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5be4fea434bso30535e87.1
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 15:39:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGJYoH/CPLbV6M7D3jelShYoAdBTT9EgpBG22N/76T7t7SE2i5mtZjm1ADKXi5RL0w8dzM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVYOoiocsxJtQ0m7683MUwqpatcBI0xM2DbUwP31bRgCJTzY5z
	I9S9LtAzyI9PaYwbDRx/Fdu080rSj2WR3mlCHc/v8qraNxyoqCQXlxgRyvXqMjL1iKvG5jbtHhw
	X8TccKr2QqYYtNFhUHXwE2MdwL2Ivp2M=
X-Received: by 2002:a05:6512:3b10:b0:5c1:4ede:6fcb with SMTP id
 2adb3069b0e04-5c50739eeabmr33414e87.8.1796945997265; Thu, 10 Dec 2026
 15:39:57 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261015142552.4128028-1-ryan.roberts@arm.com>
 <20261015142552.4128028-10-ryan.roberts@arm.com> <CAD++jLmnVpGm9pG_g777yz6XvbyAgTBCM5moYy=gAeenhjQSEg@mail.gmail.com>
In-Reply-To: <CAD++jLmnVpGm9pG_g777yz6XvbyAgTBCM5moYy=gAeenhjQSEg@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 00:39:42 +0100
X-Gmail-Original-Message-ID: <CAD++jLnsUEHK4b8+5X4tHru7xdBr30rLSc0OrWeo+7do-ceR_Q@mail.gmail.com>
X-Gm-Features: Aa3M54rsBAhZzji6oE0mr7LwxAtlLUiatNS9rPyMPmQ_GR14ZOs1Z6JbAoOwfBQ
Message-ID: <CAD++jLnsUEHK4b8+5X4tHru7xdBr30rLSc0OrWeo+7do-ceR_Q@mail.gmail.com>
Subject: Re: [RFC PATCH v2 09/15] misc/arm-cla: Add userspace interface
To: Ryan Roberts <ryan.roberts@arm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
	Alex Williamson <alex@shazbot.org>, Jason Gunthorpe <jgg@nvidia.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jean-Philippe Brucker <jpb@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	kvmarm@lists.linux.dev, kvm@vger.kernel.org, devicetree@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
	morten.rasmussen@arm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ryan,

following up on this because I thought about it some and
have something to add.

On Tue, Nov 24, 2026 at 10:40=E2=80=AFPM Linus Walleij <linusw@kernel.org> =
wrote:

> As you mention that this absolutely will not work unless the process
> (task) is tied to the current CPU, this should be verified and enforced.
>
> Obviously the task is running on the CPU it is running on when it
> gets here. What we need to ascertain is that it absolutely cannot migrate=
.
>
> Essentially it needs to execute as a userspace version of a
> CPU-local workqueue or other CPU-bound kernel daemon
> that uses kthread_bind().
>
> You *can* of course pin a process/task to a CPU with
> sched_setaffinity() in userspace and at a minimum this
> chardev should not be allowed to be opened unless the
> process has already done this and the affinity is set to the
> current CPU and the current CPU only.
>
> You want this to be enforced, but userspace does not provide
> a way to irrevocably bind a task to a certain CPU. Interestingly
> the kernel does, PF_NO_SETAFFINITY which is used in
> kthread.c. The only thing (I think) that can affect a task with
> PF_NO_SETAFFINITY is CPU hotplug.
>
> So I suggest that you might want to pursue some syscall
> extention to sched_setaffinity() such that PF_NO_SETAFFINITY
> is set on the process inside the kernel after creation, and then
> cla_file_open() should verify that the affinity is set to the
> current CPU only, and that PF_NO_SETAFFINITY is set.

I realized I have another instance of a similar problem on my
desk: it is apparently perfectly legal to have Cortex-A7 SMP
systems where only one CPU supports hwfpe. The Broadcom
BCM6846 has this.

Now that is a low-end ARM32 system, but it has the same
very issue: if you start an APP using hwfpe on CPU0 it
absolutely must not be migrated to CPU1.

In this case that should be hammered down by the ELF loader
perhaps. But it requires the same very strict pinning mechanism
as you need for your patch series.

Since there exist hardware-dictated usecases that need
"very strict pinning" of tasks, this is something that the kernel
should support and we need to talk to the scheduler people
about this.

Yours,
Linus Walleij
