# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Diaconis–Miclo conjecture on unimodality of the absolute spectral gap

## Original statement

    For each integer $n\ge 2$, do there exist constants $0<c_1<c_2$, allowed to depend only on $n$, with the following property? For every finite Abelian group $G$ and symmetric generating set $S$ of size $n$, there is a parameter $a_0\in[0,1]$ such that $a\mapsto\lambda(M^{(a)})$ is nondecreasing on $[0,a_0]$, is nonincreasing on $[a_0,1]$, and satisfies the following bounds at that same parameter.
    
    $$c_1\sqrt{\lambda(L)}\le \lambda(M^{(a_0)})\le c_2\sqrt{\lambda(L)}.$$

## Source or original work

    Persi Diaconis and Laurent Miclo, On the spectral analysis of second-order Markov chains, Annales de la Faculté des Sciences de Toulouse, series 6, 22(3), 573–621 (2013), Conjecture 1.3, p. 580. DOI 10.5802/afst.1383.

## Definitions and assumptions

    Write $G$ additively and let $S=-S$ generate $G$. For $a\in[0,1]$, interpolate between uniform speed resampling and keeping the current speed. On $G\times S$, the new position is the old position plus the current speed.
    
    $$K^{(a)}(v,w)=\frac{1-a}{|S|}+a\mathbf{1}_{\{w=v\}},
    \qquad
    M^{(a)}((x,v),(y,w))=\mathbf{1}_{\{y=x+v\}}K^{(a)}(v,w).$$
    
    The law $m$ of a stationary pair of successive positions is uniform on pairs $(x,y)$ with $y-x\in S$. The second-order chain is trajectorially reversible with respect to $m$. Under $(x,y)\mapsto(x,y-x)$, this law is uniform on $G\times S$, with mass $1/(|G||S|)$ per state. The first-order walk has kernel $L(x,y)=\mathbf{1}_{\{y-x\in S\}}/|S|$ and the uniform stationary law on $G$.
    
    For a kernel $A$ with stationary law $\pi$, let $H_\pi$ be the space of complex functions $f$ with $\sum_x\pi(x)f(x)=0$. The absolute spectral gap is
    $$\lambda(A)=1-\max\{|\theta|:\theta\in\operatorname{Spec}(A|_{H_\pi})\}.$$
